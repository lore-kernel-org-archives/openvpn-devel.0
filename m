Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21692606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  5 Dec 2026 19:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VkGesz8+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HnA6aFbT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mHpBwSzM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FKSRwiVb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XHi9LUQjDbkN9Yn2DyjUE6RMJyIya2rWxJZo/HM7fmI=; b=VkGesz8+Vtq+iZoLJEydQfjsPJ
	n26C1pTIrJ+IWjcX7QqcLjNLbo3Dhyug/khV+4Y+gfsuUF1kERp0MSQ6t1pMd/qSN3nvA3I9PatsU
	blqOh+EKNnX9r/ZERIfwB1/jiPOLJjqA+PUvHe0xSs6uFWCgCvdaPZ6lcMW6xUKcSKZQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZv2a-000000003PZ-2zg8;
	Sat, 05 Dec 2026 19:03:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZv2Z-000000003PR-0X2K
 for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 19:03:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qU53H8H+CfxHyl//jGwA0nVku7b9AEKbCH0BX8BWkTs=; b=HnA6aFbTCbdkho+4wjGF87D3DZ
 mF3XMcYTAmm3O965F3yy7KJKbspPSfTRsNr/ld3solt8EMHsNPVA8PpTwb6bCm8zy41KvONOU/6QZ
 smVK0JfZiV9mRnVGuG9IgBSamF+qz3bgGfq4VhAaoVlalkjhOkggJ6QxdffNmA9p0rTU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qU53H8H+CfxHyl//jGwA0nVku7b9AEKbCH0BX8BWkTs=; b=mHpBwSzM7G6MaL7K+d5FGlPYF9
 fvy9jlkMBp0h2oI847pa70RftCRH0UO57vUSP6iT5TtR2yDf7mKkXm3bsP55Zv7Pit6QY2nK4bXyp
 ABUPx7Ax/F7pcdQ/6eRBefdBYy6krwcFI/Pux+PMfQ2bXaTb5liXmCVhwUpVDfF673ZE=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZv2X-000000004K6-2zZk for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 19:03:23 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so14283945e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 05 Dec 2026 11:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796497395; x=1797102195; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qU53H8H+CfxHyl//jGwA0nVku7b9AEKbCH0BX8BWkTs=;
 b=FKSRwiVbYskqRGKsvZ8PwhuK2PkhxNBPQuhw1kfWnNGGawuXzHogmU0sD2853AQl6o
 9YS1gaWN6FDTpHJyh45G601BKTIkWlC6/DIfNEge+D09P/DD1Zxssi9wlc7taovI4tot
 uNWBMZ6bMKEEnqTfId9NO0WDTb/XtM59FFl3Ic1JTZUqiS0+k1g7zoCuCG2hqLE452N0
 8zoU4WHtP7QEk/eLnNopWaidigeMk+UZBKET73weU4hYGHDHpSo4gdm85gV257eUmUbh
 1Jj2nTXdlHve5f7Cq7d2hsSvM4oLRLPNwyJE5fOGWkuBVNw7aO4RjY6yEvoXveFBe+Ua
 dGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796497395; x=1797102195;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qU53H8H+CfxHyl//jGwA0nVku7b9AEKbCH0BX8BWkTs=;
 b=wxiJ8ZkYsjwmTxf4+qaZxE38kfREvoulxJD4FCDNpZ3rOEq5w1oirs+aE0QJZqhepH
 5O5363Ot2q+5j7XEg6Ti+htyhrNSfOCikgftgJHoiqInb437aOJ0Ot4KRQaDGcPQCpSP
 AihWswldNfXJmvtC1AocSlCTP6FUc6LbwmUJVnkobssXrtFPPqBOcBzOnzRqkSscWK6T
 B2WvUPD2RePG7+tlr43o4nsWpqcf+JhNn2O/lHZFhgI95jd5B54rgSQ5cTrcvQ1PGpMe
 1tSNn6rVJ5jLTOa+BqntYz8trtdFuac/QCTt3vfaC+uCvWAb8zPYP6q0tYaYJHFWlige
 o6Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErEJ/YDEiOhqIo+CdKHMK86+/Urmzu/TJGmryr5m2L3iBAX1FTP18rN17qCVo39lEvhoPO85c41zEuhYZG/z@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+fYEuDskKKuVJr3bzIo2ZBBvYDKmLO6CqnTEPIky+eYG2lXLR1
 fBZBeUCEHNajUKb7bU1KE9/S8KbU/nNa9d08ototLW/2uU0zYVQDv3MNBSaDLuFacaZwseq0GnG
 62I1UqLDjhC4KZTAzkA2o4/2Hx7GOme6+o8ElgSK7oo0uoi6+jP8MaNbxHec/+V3DU0ozVwoDrP
 Txw5SfNA==
X-Gm-Gg: AZFdTZcpNcFgyGZxxCa6S6V/kzSabs9I3PwvInpqriG5BLnrUjXFc+2FWIzPcNDibyp
 RI+LG2Wj4KPrJlgMZM6J4CJd1+CJrfUp07EG09x9nuIqOl1FVO/0hU84UMUpTna3eLE+FC++Urs
 XZ1XUNpgKIw9zMTq9DKpBNpTyCxQM5iFFrl/lsOaNMkYEQJ5cmSMdVsiQa+N3dhNbejliQXiY0H
 Y+YJSVJtImrO+hHT6FZ0QjLvG3XfD7AHNYdi3bWMwpjRLYZULpgOzrZYHFvsuNii5k8lDIvq6t5
 4Ke0WVnKf/EkxQB1r8IVR4hjYKL2jZqHMRTDBImobBqqpVqyDi3RtMcL20IOwEeR+NRdXd9b4q4
 5eR9M9oa+3Ar/xTM9ZbiFVn1b1V0Wl7+zWRhkcQFxX3dGrbdQvC1Na91fEXt9RgCDlFpffLC4Cl
 Yh60YxvlqXRsu3+ponra+8mp5TPDFJ7GgoJbKItzvqMbwiCmtiWWceqKASez7ELm/+NGQFc1bBE
 2CkoZihegnwZyC1djVw6tpBTVByZNC4iZzb8Tvk3W3xFFWx5ZMGWuhKc8xCC9p0nsMnmrng1BTq
 G4NzcsaPsqIZqZxhPqLgKmxrPYTOpTGFGltIj3kaCyAZiTErrjBF5tTEMq3Ebr5vyOdLSu2mfC1
 gHkb0BtJTBLSFC/5633pQIzR2MWj981uvMyUiEmNrf9mfKtHflWYNLJO7UOFj9rFJ/Cuvvlsovn
 JSB8WjRZmOQusgcw==
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id
 5b1f17b1804b1-4bbeb8d43f9mr114053045e9.20.1796497394903; 
 Sat, 05 Dec 2026 11:03:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm265308465e9.6.2026.12.05.11.03.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 11:03:14 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 5 Dec 2026 19:03:13 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
X-Gerrit-Change-Number: 2150
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2150?usp=email>
X-Gerrit-Commit: 018c5b85800d8c11d29933e9b38996cbd7f6af42
X-Gerrit-Comment-Date: Sat, 5 Dec 2026 19:03:13 +0000
In-Reply-To: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
References: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDY0NDM2MDAwLkllOWIyNzIzNDg2MjE0MjMyYWFkMzM5OTFiMjY3ZGMwZmY0ZDFjNTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <04d2bbb43746a92d1fbac2502b23bb12eeea8c6e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZv2X-000000004K6-2zZk
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: add
 route_exec() for the per-OS route commands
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7214105192055867379=="
X-Spam-Status: No, score=-1.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7214105192055867379==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="J7VyoK2x21Q="; charset=UTF-8

--J7VyoK2x21Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by R=C4=83zvan Cojocaru=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail )

Change subject: route:=
 add route_exec() for the per-OS route commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Set Ready For Review


-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d=
1c535
Gerrit-Change-Number: 2150
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 05=
 Dec 2026 19:03:13 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--J7VyoK2x21Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by R=C4=83zvan Cojocaru=2E</p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">Set Ready For Rev=
iew</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3D=
email">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/215=
0?usp=3Demail">change 2150</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2150?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2150 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit=
-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat,=
 05 Dec 2026 19:03:13 +0000 </div>
<div style=3D"display:none"> Gerrit-HasC=
omments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div=
>

</body></html>
--J7VyoK2x21Q=--


--===============7214105192055867379==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7214105192055867379==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7214105192055867379==--

