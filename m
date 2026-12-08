Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F93606A335
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bJbp99OZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kRL2I+Vk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MNGLFTlh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BnJex6Eh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J4MzfYGpYpLfEzvtZxQ3gGAL8sgYkEjVkKccjw610/g=; b=bJbp99OZpal1qCGzBs4zqlidNn
	euWQrpYradHZAQB+nVq3FCRNuZEm75SoZ38XbE1+kPhHIBPWVjj1tH+J5qB5CpqFvTa3FHTfY9xuH
	elk5bEG0vNecM2Oiz+esOXjMHBbZ18eefn8JbiG6TN6mIcQFgQbO+hnsFS6bzKeWdGhI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaqcc-000000005Y6-21Nq;
	Tue, 08 Dec 2026 08:32:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaqcL-000000005Wl-1gel
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:32:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+PqXCyF9WjBQvzqNQp6M+0rbOiDzCv8xZIbKNaIJBqI=; b=kRL2I+VkSMgbpecfwrEFX2QP51
 K6o38Xb50VDUsttp//eERCw2ifRP3NKWbQmW1/D+JuoZZRG4WmDbIj3YCd1M9jiCrAYMm/mw0HpTe
 SM/no6yNhR24KIjG1bdmduTDuqxqLnLoHmgLn65nkOLyWMuwatIZibd7Ng597KSEP8z8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+PqXCyF9WjBQvzqNQp6M+0rbOiDzCv8xZIbKNaIJBqI=; b=MNGLFTlhDKVeFvXmws5WwsK3ou
 wF0p22oVsa91/PdnJnphaLpTpS4D0loQZTZCA2sWgsivejW+xGHdcDuHIUIbSmESIyiNgOFUPYqNb
 8QJAk5CWszWLDR9XDw4bJjCwxbjQceOeFe/ZHc4OBGTnsXLFCfE6LQaVZ23VTPUm0tFc=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaqcE-000000003Ux-0eMx for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:32:04 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so6817855e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 00:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796718715; x=1797323515; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+PqXCyF9WjBQvzqNQp6M+0rbOiDzCv8xZIbKNaIJBqI=;
 b=BnJex6EhoVtNe3LkuCjZ83SnTf9iMJH92nlA8t+gb4+hYBSnfygBSEp6vXSzhViXLU
 9vEDVHC6N7w1k9ogImI0RTByvzAMeyp0Ciiuyx2OY82kwGrp/QBXtGPJS+zLGo0fiCzA
 0bKUvJ7LgWNrvXepCjA3zy8PqigcaPyG/9zvlFrpJDCXcvKswyLw91Sx6tNlNZdP1cBa
 voF7OXPA44qauaQhu4d7WDWLTpOPmti0karwbxzQEPheKSnG4c0KLx2zly6WosRTFgRF
 gf2o5Eh5ahi3r0n4+DDDHeSPLQSbJKi6II1EuUcLgFeAvfDs9WXBe0JttXiZ7Ne0Q2SB
 Jvaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718715; x=1797323515;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+PqXCyF9WjBQvzqNQp6M+0rbOiDzCv8xZIbKNaIJBqI=;
 b=GT2gkJp1QslMjw7FixRrv9Uqi9hiBAhb202X7LqrH9y0d6EChdYARMwhlMYbabY5rv
 LJdrroVr8mU8yHeXDe49/evFfLLmBl+mTXCY5CwvdqB1tjSn+lYKFzdf/K9yUCOgPqF2
 oqo8VE+z+EdDRwEsnEN62wUoOgB/oe01iM5VsuU3+XL5Hufon3/baRZDh+8786HgOVXZ
 i37OOw+snNrQl+33WAnqBh9/ZOLU2XrDlqSrXO044QJj5q0Fva+9ZgVaINZUoVyhBoxO
 TzgLMbGU3wBsE/FS/BT1VpeJv6XUkz46wG1azRXnDr84f1B5cZ2+Bdq9LsM3B9Em12My
 JPkg==
X-Forwarded-Encrypted: i=1;
 AL+hErHAW/Tt/GwiFbX9kit5p25TLDpQWblBfHHwgJ0CeD9C0Z4cYWLJw5Om8rcSr0jfW0zHjAr/ZqIPSlbcAIKW@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8TL0qV0ugxWFRW03g5dy9wModLiliFZCQiRHobjPG3HiKMnZJt
 sjBHxmIsmrfI8L6J1atL3bUh+SZyEse4V4f8fYjRxSV0nRy1X7M5rF1XzaSk7S99qV1PPGkkTin
 Q3zzns/tXFdnPbxe+ITsyv3P+izazyzUtJ+0vUWwgzaCzkeXQ2gHXUdC7+U+KyJ4tl8nl
X-Gm-Gg: AZFdTZex5GbiRtM2++B54rFiZ7FsyJwaEv5HK7afdxpIpg0eCG44g5jKtApJyvNpaIg
 vL3SnpgTxhy1c8m77sXtkzdvrwGDdQtAeP9+MI61rdihCYJ0Lbci6ccppovXkPDRXEdUEYKX6oz
 YWmJyJxdjiCOPXCt0MtCEewA5cb6xZrBNgtbUtEP70Lu84Vd8irKObqLoZAqiko7VJVvede8qL7
 u8MaMTvoFwW/TgSgLejcGhdMW0xCuRwCJR0fRw0579dZORFcqdcweaNW6foudq0p+aTWDmQz4+j
 MmzWTgUX3Q95oLoqmQRNvrQZyvQ1lCPotOf/2DQSvAssvpnc/ofNxBxFVApP5ZOCeaiJxqB2KPH
 lBhuy396MO5X3/Z62jQ5mIg7PoofjodfaXuOAZXL8OU1w5jx3w8Z6ykKFyud8mxaocowXImhO1I
 s2HSFimy2fglAM+Rqe7CywCTLJXFDASJJGrTzWZH4Y7BXs1U13nK/AiZlrmHip2oQU3FekXA+cR
 bl5L5j0fGQjdYyArBWig3E9tWesTCslSsfTmkgf7AtOIReaSYJru89UfJP8qOBk7yiSRO3rzyk8
 nzSaOmp8jxZECwMdmm7buHKqJTLFoKp3t55aivmWeGJ62kbBGJeFWPla59fdvMNh3n2p39vbBq9
 aybU+PPLtwsDmeSnIjd30EeVSKpnNPL0rQ9GCzxjbaBJkvVQz2rREAfQuNio/++y6hCyVIzXfnA
 ZKihbvCbPHH+HbxQ==
X-Received: by 2002:a05:600c:6d10:b0:4a1:c6f5:2450 with SMTP id
 5b1f17b1804b1-4bc06bf2d58mr28250805e9.17.1796718715358; 
 Tue, 08 Dec 2026 00:31:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c126fcsm47941745e9.4.2026.12.08.00.31.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:31:55 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 08:31:53 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I8f3545f703126dbe96f809e69ad351749b14b1e1
X-Gerrit-Change-Number: 1719
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1719?usp=email>
X-Gerrit-Commit: 05458f819cd4616f46e2d080d6017fcf19dfc501
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 08:31:53 +0000
In-Reply-To: <gerrit.1782134588000.I8f3545f703126dbe96f809e69ad351749b14b1e1@gerrit.openvpn.net>
References: <gerrit.1782134588000.I8f3545f703126dbe96f809e69ad351749b14b1e1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyMTM0NTg4MDAwLkk4ZjM1NDVmNzAzMTI2ZGJlOTZmODA5ZTY5YWQzNTE3NDliMTRiMWUxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c6e7345015cfa471c7eca155ed8a90004ab9d64f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaqcE-000000003Ux-0eMx
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Support p2p NCP
 negotiation in p2mp mode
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
 lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1798684359324340296=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1798684359324340296==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9O07Xw8T3rQ="; charset=UTF-8

--9O07Xw8T3rQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov=2E

R=C4=83zvan Cojocaru has posted comments on this change by Arn=
e Schwabe=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719?usp=3Demail =
)

Change subject: Support p2p NCP negotiation in p2mp mode
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5:

(1 comment)

=
File src/openvpn/ssl=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719/=
comment/86b29140_829a5bc5?usp=3Demail :
PS5, Line 2361:                 mul=
ti->session->opt->push_peer_info_detail =3D 1;
> Here (and above) we should=
 probably just use `session->` instead of `multi->session`=2E [=E2=80=A6]
S=
orry, meant `session->` is what the rest of the code uses=2E



-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I8f3545f703126dbe96f809e69ad3=
51749b14b1e1
Gerrit-Change-Number: 1719
Gerrit-PatchSet: 5
Gerrit-Owner: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld =
<frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Lev =
Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-Comment-Date: Tue, 08 Dec 2026 08:31:53 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>

--9O07Xw8T3rQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov=2E </p>=

<p>R=C4=83zvan Cojocaru has posted comments on this change by Arne Schwabe=
=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719?usp=3D=
email">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; p=
adding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl=2E=
c:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; p=
adding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1719/comment/86b29140_829a5bc5?usp=3Demail=
">Patch Set #5, Line 2361:</a> <code style=3D"font-family:monospace,monospa=
ce">                multi-&gt;session-&gt;opt-&gt;push_peer_info_detail =3D=
 1;</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: =
10px 0; padding: 0 10px;">Here (and above) we should probably just use `ses=
sion-&gt;` instead of `multi-&gt;session`=2E [=E2=80=A6]</blockquote></p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">S=
orry, meant `session-&gt;` is what the rest of the code uses=2E</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1719?usp=3Demail">change 1719</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1719?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I8f3545f703126dbe96f809e69ad351749b14b=
1e1 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1719 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Tue, 08 Dec 2026 08:31:53 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--9O07Xw8T3rQ=--


--===============1798684359324340296==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1798684359324340296==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1798684359324340296==--

