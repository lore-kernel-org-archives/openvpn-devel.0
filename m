Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6924F606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ilR2GUJf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ECgiHDm7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KyhlaMHS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NkvfEhq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WND4Rn1FzC3hZD/kUinaWQuSciA90NOYWs1YIwoCgmU=; b=ilR2GUJf4wOwOCy3nrxCeRNhwk
	k5Nkv9IIIuew4VhN3msqhvIfW7Q/TdtVfAhw8eQXxxzDZwiGm+3WUYjZr0VXm4UofzeUzFKGSScwJ
	hq3+ODs/qEoegLs28AHQXG2w20fcSy8qTI72wsFvLQnz//nV6AhqyNgbGV9Z2xGBVo/I=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ1S2-000000006Gw-0nKi;
	Thu, 03 Dec 2026 07:41:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ1S0-000000006Gm-0l8W
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 07:41:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xgx6TTaDQi7YDBtrT4fBZvNF/zuazEMqgE6fQ63c028=; b=ECgiHDm7jBwXTDHe15dfOpbG49
 lXfYqRnt8ppKitPa8eheqYIKkm4zbIIdT59dr7oKBwnY7iURS0LpXk+jfWr9g1Bhzdxu2Ki1GNypz
 ed6h2L6P28Z56s8eAN0v148DCncDw5cgiioeWJ17oh5Ri9hsmSIH4TmEwz4D2NHOOFis=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xgx6TTaDQi7YDBtrT4fBZvNF/zuazEMqgE6fQ63c028=; b=KyhlaMHSaOOrAWvw/La96FglOE
 Cl+HQzGlxDXPnsVxiCHTpnJ6DADKJ3cVKVUH4chatA5sHRNe+nmt7OwgUjWoJAYR695i3qF59YH0L
 3f+MEyOcEChjEV8BizHl81de0HhOUWiEPgxzjgVSzPW8Ets57K3JPkvF3onybRFIIZ9o=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ1Ry-000000007xb-1ex4 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 07:41:56 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so7664206f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 23:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796283708; x=1796888508; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xgx6TTaDQi7YDBtrT4fBZvNF/zuazEMqgE6fQ63c028=;
 b=NkvfEhq5RDzTbRE+176OiNhCtz9fhT0srs6D0ypR3NqjMa9Glt74GSyDC6GfUV1gFg
 4Ke7wveQQ2eXF0MdLIL/tjXIwhEclgp3bNVKf9dTNxyRTMJbEzPvnrUU+1O/8Evu2ug+
 0Vq2zF7ZmfUpd3w3+tiBujqzeN3txbUQ2vj9eS66WgQkRvvwiWzthTA9L4zv1zL9tzno
 i+RFjPH21h3CvI0V6cweWP82Xw46tgabYGtvfBD/6boJ5Fc9bEVCpAxDBgb6PLI/fAMi
 citHKssyf+hSwHVEaoH/ljwzLpctV8fQzDf9BtnCeccYGdZ570isRkT2wFpmpxr2L4W+
 Z8SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796283708; x=1796888508;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xgx6TTaDQi7YDBtrT4fBZvNF/zuazEMqgE6fQ63c028=;
 b=xl+eCpUFzGn7UbMtE99j+Hqw/QVISwGZ6SHFxwZtaxHiAdFQfVAhjLF8amm7o+35JY
 6iR8odp17aYmqgK4XAGcNxTOma077cEGmq9HTs0ZKat5y+ADeF4bGBWwoTpE1RPrQK58
 WIaSeg+ddy+fEpyNgrR7eawiItTo1M7PYvX6UsrE8xHOnWNbVmZYCmcouqPq734IHrsE
 dqe8dBzbnbuaq97YMoPwuq0CF/7Pjp8NMFjX5gvshfzpVJ2Afgn6KSSJtziv6KkGY7n5
 4gBMpSI014vEwsUQ6o4LnycMM4tykfxIUX8uaHL092ak51aUGOt/md6AKOUhnUFWeRJV
 g8nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHElqG80cH+e6wFBUzVd5Ind+koKBrFje6gCRmfDlTvr29t/Vg34fy8gj51thYJbYTFXDUO9YgvhGaFV0Ga@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+72cvt0bq+uSD8d5LDq6C2QMMq38OV5Wz6zvwKowvL/LNN0cdh
 prfyUMzwNx/rcSIJrwgTXIjSCG5Hs2VH1F/U6dpY2zFAW2jtYIiLU3JqUvXmjBHW8+wtXdG69ef
 s9K5lXvRKDyWDeDlCrvGiXdyHFciJ9dIb2ohKUE3+I208OnxjPHozt5MfybPieqHSs9zxB0qlCd
 cFEaTW0g==
X-Gm-Gg: AZFdTZcA9daVkZfuFuPIFGL33468EAqifFiVPSiCp11BNq1LjwyQih41nsDfpovnGud
 G9WeCsTzod/IsUz9Lv+Q+5jUyWX92H0Sd3gswMw0gzrb69sD78Akl+T2a+TN1ixm86qYD+asS2E
 Hl9CSrWSMH8g7eLfnfhKbPfU0cPFzh49NAxoiPvWOM8QmzQV+b81t+qoCfZ4Kn/x8m9j5/0COBo
 RxyTfq3Zu/M+1blw2WdXiwqeP8NpjOLClPSZ0pmIrKko5lRcyelfnZjnJIjiVtJyj5KNdWG0wWu
 G3jSPWi54TgwxDNBbSTEZnAt7sJmi3gyr9/r4rLrKlTgDBhdWZ8LCfnZDkz5C5xKARVmgtXMrEl
 wDJQpPWw/NhuIe/YxCQvs16yz0DMQHRa4+Uci30djkVY+aAWKJQjVJv3Chg+wywvdSkIbc+MqSO
 cmeqRlHYkPXcNRNMBl4wnB7z7YDmgkOJ/T4nI1eVg3mtz0JBfJFFBTFpQ4SDwb4ndFdcIQiAhv3
 LVVHPJbGBrwr96JsN9b6UdbhQQ7uAMMIHlwdiueWIYwMtTw7yFLAbyI5y9BPipDK/FQs7Y5I6O8
 ZIZLjwi2A+9IOfKkEfaNcpGcVXQ21V1fB+pSkgJ5+a+Fw4OkZ6Ubm88W1vRalvSi/LREu10BwfF
 XUbyTonMiVcs/SHSB/JVya9H9FYY8koWxS1dX+ri/wHO48k4RJgRUyoYmoGmqEAmcfOEsWyzQ4x
 K7JUtLPiinu+BzK6jMu2i2cyu7R+SIiZKx42k=
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id
 ffacd0b85a97d-4b76a638a20mr60549471f8f.20.1796283707071; 
 Wed, 02 Dec 2026 23:41:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf62f7sm81411327f8f.13.2026.12.02.23.41.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 23:41:46 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 07:41:42 +0000
To: Selva Nair <selva.nair@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
X-Gerrit-Change-Number: 2388
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2388?usp=email>
X-Gerrit-Commit: 539b505359bafba6c53ba8ec518d827bfdf288b3
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 07:41:42 +0000
In-Reply-To: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
References: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MTgzMjYwMDAwLkliZDMzZjIwMTA4ZDNjYThkZGMxN2YxNDU1MDJkMjFkMmY2ZTZkOTFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2e648816d234522fdbe5e1e07264296a1c339f73-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ1Ry-000000007xb-1ex4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: pkcs11: Initialize
 pkcs11-helper early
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
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7667332210330381852=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7667332210330381852==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="hV8KPvTQNa0="; charset=UTF-8

--hV8KPvTQNa0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Selva Nair=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Selva Nair=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail )

Change subject: pkcs=
11: Initialize pkcs11-helper early
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
=
Gerrit-Change-Number: 2388
Gerrit-PatchSet: 2
Gerrit-Owner: Selva Nair <sel=
va=2Enair@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 03 Dec 2026 07:41:42 =
+0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--hV8KPvTQNa0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Selva Nair=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Selva Nair=2E</p><p>Patch set 2:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">ch=
ange 2388</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2388 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Selva Na=
ir &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Thu, 03 Dec 2026 07:41:42 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Label=
s: Yes </div>

</body></html>
--hV8KPvTQNa0=--


--===============7667332210330381852==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7667332210330381852==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7667332210330381852==--

