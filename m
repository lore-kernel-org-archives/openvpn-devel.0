Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E65606A329
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FFh03Bhf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JzDZLt2d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Su/fKMXl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VZoZsfom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NhaJLRFDbsi3wW0tC2qfbNo04JTJUU2Yy1F0/r8Im4A=; b=FFh03Bhf6+KIqvj+hnQjva2uS1
	Qff4aEnk2BvxMmjN1g62wEHhdPiEBMl3SNDbpcuncFGFQCop96WclsvBITV1hnX7cakDsklcF1zT2
	b7h6G9GvcYxfH2mFAsEMpVjE72XU47ADVCOgXYAzc6zq9XABHDffge+BwCfgRr6A51E0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1i8-0000000081J-0rnI;
	Mon, 30 Nov 2026 13:46:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1i7-00000000817-18af
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:46:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ohu9IvEv1FEOf9WkW+3k1K2LCE+c53CLCi6rOAQBT3s=; b=JzDZLt2dUBgv0mtYSKLxWmH8Sq
 0r3OjNWHVmtMDFwEDE54OaiKqR0SeR4+LQJcnRegnkiUp/PJ/otUjYt1Rg5NnrGoyGmNjRPrIITKp
 W119gP71gP9CMBPJN5vqB0qWYwRq1IZt6lhBYf2gai0RtZUvLSSRYV5L2/2UXct80KTM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ohu9IvEv1FEOf9WkW+3k1K2LCE+c53CLCi6rOAQBT3s=; b=Su/fKMXlJzGh2NFzHZnusJoz1V
 MQwBdysB/Yy1JniOCgvqnibJyXaJh21g6I0xnfJENrV4f2yqdQ7M4pEzYO8MWayv3YAdM7hVB/oe9
 5ngmGgrzAJpM2u7yLZTwoDmT6b2i71onbw8JxLV+CBhOJHG5LivoyC+X63UEfS1yzKbc=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1i4-000000004Yd-0noC for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:46:26 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso858220f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046377; x=1796651177; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ohu9IvEv1FEOf9WkW+3k1K2LCE+c53CLCi6rOAQBT3s=;
 b=VZoZsfomzbMowjgUvPKu+QXrGgQKBYNiSEs4KmXl650DDy8VkoVVyWETt8+30qz9a5
 gET+4OShoOwNhFvJRNfJtZPbu2DiMcI36sGllC2LDn7NyxdENRdMbZpGAzYP+7EDY37S
 1ce0VZpT7vMb0nATP/mLk71uzDa/2KjQPvWAdRmI5K++xzbx6BRo4E4fDhnyZFp+j/Dm
 lQEM+h2eobFrDTbiI99uGFbgLRKZ78UtRpoM7cUsj6waRoNsZGeTKwkFouxQNFer3vCO
 dTL0RYJSuWCIjWfU6ps2tFLFHRxoAbrI+xw6W87tfkreMpgT4bcuxk8/lHWDzmPstQii
 i7XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046377; x=1796651177;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ohu9IvEv1FEOf9WkW+3k1K2LCE+c53CLCi6rOAQBT3s=;
 b=JlE4q2YjRGq2EF6+w055MJnF3Yjalxyrta5UxfE611Ya7VImKlQ/YO6yT2lb1TnIKb
 3WPwblkyYRbAUa655ugv6vPggtOKJNPp6HXYeM+rSRFrwOZcwOCG5iQSZmv3aaku+uxY
 lDpb86Mv2TsjgUeDYIq7dh2JQCAuseMZtB5V/oKJiEyTZD5jOBiD1O3bzAv2YY5y0xgq
 6UPwoqw1aSamc27UQ7+5F4UXLBkZhU3UbmGwPnZuBQtQL6LeP/RQ8d9tI3Bjv6cwpYnb
 kmpSgwEU+b8FautpY7lGaw9K9gFWhrTEtz7Tt2PwbtPa+epxEE1XWxoo0e32wHnrikJR
 7LvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErExhPDiacBNzs+iqD+eMAveyNfOY2l8Rd7a+5KZ995gotEdtNLb+gcWvR9dlIJz+259l2nM1NLvJiAwl2fY@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/618kduCXdeNXZpzeQX4AoorZMG3btwosBZX4K6bfkuvewbP0+
 XOPxKYGCfwDOdU+kWFmvmN1lk8UJ5Efhoad/dEYos+Yna8hZS20XYquaYK0ebPPIbG6n46fmC1F
 p73XksUBNfUuYUpA12gLQ3bAIOjpB+QErJMCpD2CylTee9UTdULZS6AWqmAG0/RBpiV5j
X-Gm-Gg: AZFdTZfN33TtrmSbolZreE9yFYAl9oIi+M+8kFppqioUKt4Yp5CXcfdA8xYauNYMTzj
 5zHHBGzrbPxZ2HCmXENRpacCqgsXrKBqzz2o7Ia87kO3QFbvpWP6h3YGJTsao3fQduxTcQLNhe9
 +XGaEbj7nwQIPSgPFZkxsvoQPRW4xo2wPwvTGYwHigAppAMNhT04bE4A1w5jY1qE24yM/kkZ8tT
 VMwkb5C7ChcvxGz3PX+9OeZGHTiFgyyR89qUG/QiQdiGtAzso390Q0fs4HfaQT3xsprcOu84I01
 /KZvs5cd4hdLsVhXZogi1irbIpetVuIR6oHpycr53A26qdDAMjgFZdOBN1XLpqpcYxQsEijMTvZ
 SKWgJKAHVQBUsqWyS/GBqsRfUgDLnRVi975+QOCQ4jAMflWEp8kuIE7bffFbzElV2kFFNn3I6Xi
 HD0/QHN0SU+VTLNeZlfEcUAIHkMDYbZQbv4Jeku+/baSc+EjXIlQHuqm1Cv2sP7v28cCVTgyiXX
 AV2yH8RzIXDi9ODk08uFKu/GwpP/Pe79ZeWznjlEcQW1D7gU0POyMm7fOVmPWVcgot/Kh7rJijW
 wvt/2PLSBc3WI3fKjt2vA5zNO/fhHoskIHGOHmzb8W/b3UnIpr7NQw06rMccFLEdDDsxbDHqI37
 FZGJwMiQzDYx6urVXeN2SourO0Ydqj7UdkNuZxbehVwtY8BgrVEPrY0s6fdeErQ/3nxrCTpBmAB
 u6WsrPl9jBiZQje28=
X-Received: by 2002:a05:6000:983:b0:4a8:8e3f:92b1 with SMTP id
 ffacd0b85a97d-4abb9085022mr62453129f8f.55.1796046377210; 
 Mon, 30 Nov 2026 05:46:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2052c8sm65260239f8f.41.2026.11.30.05.46.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:46:16 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:46:15 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf
X-Gerrit-Change-Number: 2355
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2355?usp=email>
X-Gerrit-Commit: deaaceb209d5853458dd5c5eedb93fe359243a5e
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:46:15 +0000
In-Reply-To: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
References: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njk5MjA2MDAwLkkxZjc3NTk0MGMxM2NmOTg5Y2Y4MDRiZjYzN2Q0YTYzYzNmZTVhYWFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5970a69bd097e967310189554b363ccdd5fc6dc8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1i4-000000004Yd-0noC
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Cleaning up Windows
 error handling for sign conversion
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5028614658251286587=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5028614658251286587==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UgL05sMQ+/s="; charset=UTF-8

--UgL05sMQ+/s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Gert=
 Doering=2E

R=C4=83zvan Cojocaru has posted comments on this change by Fra=
nk Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2355?usp=3De=
mail )

Change subject: Cleaning up Windows error handling for sign convers=
ion
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 3: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2355?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf
Gerrit-Change-Number: 2355
Ger=
rit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <=
gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Atte=
ntion: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Attention: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 30 Nov 2026 13:4=
6:15 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--UgL05sMQ+/s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Gert Doering=2E </p>=

<p>R=C4=83zvan Cojocaru has posted comments on this change by Frank Lichte=
nheld=2E</p><p>Patch set 3:<span style=3D"border-radius: 3px; display: inli=
ne-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Revi=
ew +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
55?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: =
0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2355?usp=3Demail">change 2355</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2355?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2355 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openv=
pn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:46:15 +00=
00 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div s=
tyle=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--UgL05sMQ+/s=--


--===============5028614658251286587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5028614658251286587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5028614658251286587==--

