Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABBD606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ejrxGwS2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZGeqjCJq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aeDGuDi7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Ugipc1nl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dw1k4EAVF+mWc0f2aOVu/uTkEyMVMtdbDPZinwmEFNI=; b=ejrxGwS2GasjUZyWDofDla4P+a
	i/icq3RVW4b97OEueYOeu+UkJtegA9mGWm8xED1cptMF07FfGX1j/avwNN/423BdEj0fjYhhiPbm0
	XZyShp7Ahv7F6AHMBD/HY4gPTqlduX4r2Dgeo0BRTCmxcmw4Yk1p8/PAYQGmWJB+YRCU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfyXu-000000001nY-2TdO;
	Tue, 22 Dec 2026 12:00:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfyXt-000000001nS-1YJ3
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:00:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gkUknbSPlWn4nEChuzsAlPnOQRIblLe8y2bnCmPY4cE=; b=ZGeqjCJqyvzCl7yG6yz+dPjHnp
 6PnLYbVSuJuKlkFub+8ZUejLo/GjeN6QOwQMPjvzHnBW4mmAlhcuk1rcfyqdntm3VXrWBqoqeq7Pn
 P+UlUQPub6FHXWYVhTgtVavid1aL9Bmh5yhuBbpMQ4uazanlf9/fZ9mxW7p5gpLk3XOw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gkUknbSPlWn4nEChuzsAlPnOQRIblLe8y2bnCmPY4cE=; b=aeDGuDi7B0FTKZhOEPILy7N28P
 7+wxXYOUl5rrh7YBk4Uv7i/Qllr2U7s1DJcdXLq0PDcVgMVn0BYaurgSlumJZGzadTuwTd0/D/hYs
 IWcO75oLBVj8BM1qjCr8yQXBXVVGNpOq6JmtsZwmm8B1PEeTjscGNcEXG06J9fBGdSkc=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfyXq-000000008K4-15gd for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:00:45 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso5378145e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797940836; x=1798545636; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gkUknbSPlWn4nEChuzsAlPnOQRIblLe8y2bnCmPY4cE=;
 b=Ugipc1nln6adYzSSrGjdA41RMSvvahbzCP84/8G/PcdTuaXQ6DzFcsXpXi2exIy/kg
 Y1x8HC/Mw/kjNR8TtlvelE3aclj6bGzTLwTqlMrtdCbB/6AIJxbDhc7HYrD0J9s+lb4T
 dXDI+ktmgrFWm8q8EXhFQ1mbdzdKXwM6cYe0EeILBrrTeawOpESG/0BA5pU+80uIioxe
 Npgd/F+S8TpJhjR+jjetU5qd1YGs+8tgSx4vXgyzOgA1kFnyu1sex9MQBXIKQmnGOGAo
 mTwbYXSiIyIVOatdmI7S1PmOWkJttCEwBFFYGNXNlaR7hSjfw9/DfkRhinb/9GOR6ypR
 Wnvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797940836; x=1798545636;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=gkUknbSPlWn4nEChuzsAlPnOQRIblLe8y2bnCmPY4cE=;
 b=slgofgjtm/DK152tjup8ixLX7xM1Omdp67CLf/7deIy0cNCeBl+LrtsmZ1kHR0FjIb
 7FxBEV2P9x1f3wUepL+W58wn03j8h3ped0DY6ZWoYZ+2gblfCTSwiZFflWpkvH5jlMA/
 A7T/zEg8jSF1HC0dCPNil6gltlVikTroocrCDq4gR9r1NbT+/huOgR/lkXu8m1Y4sWcx
 mQ8osCbStVhlbF6tlVi1vZ5KqnOT5VO+JlJQOnQADCPojHpfWFMkYvreu6Ekq7AzTVfg
 3Hfl4J09sNMgx47UB1ZFqLbhzb92vDS/lcaKAbOO9yqZxgpBmFGlMJW8tEzB9EYVKFDb
 0WOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE75CmGd0bX+7QytAHWwHyEh+HBowYVvvxk8sP9HnII3Hzo0IXsfn7Ez0mA8/qZMorY3v+Vnp2P3PCHIl59@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG82754VjvSC2rBqVtfht0UzOOpA4/KFXQ965lTwHfCJtZHammM
 0INymc46a686QMLjE+vWr6jS4sMdmEp/RNhQ54td+I3A/gNoI4jKLuTtdHp97qQqafHIymIzWpn
 f4fnOYR6T2q5sl+Jjme6etLoHVDgFR64Fpi1q4G3OpdrUJwe7tNJhYBUliP0zNXQnQAQMtgQnHn
 J3/t8bhw==
X-Gm-Gg: AZFdTZdStpeAjavv/Y8CosNUM5ZIcKlzRPm/E3POLtqHcV5VAHgEOKRqE4g7WI5VV5t
 64ATyeF4QRqxMOLm3/Empmt8kMSMM6jViCk7rP8x2FuemVTFSrMrnUuP2TX1Bk3Gm3lCqesXJDh
 3E3AsckZD0P9ffD5ZtO7GS+6mc6OCrLs+H2AzSArFFaYBZFzjGFW57pDTWN9Gd493CiwvfeRL3t
 hG3Wa68uvnK4qQ0rDbge+Qr4rW5NyDdnQKWEBrK4isU9KgWqGZGgMEiHWiOTEX6XuMCqPz22zWI
 eMW3Ti98N1vXynwtav1unxJAv9ZH1/g3ev0P0v7pdlmDhNuRIuyuK2h5Sc/TvrRQ/KdskUzzPRJ
 FLHDyD73RjB3Bder8QQ4s7f2SZHr1mc0c41n1fOJ+mB3k8t6L8dcd+1+908yxDIfjRZLyCddKtY
 bMzhLmd2e8DGJdCwe9wBezu4fUU9/QzqwkDL8tjxRol6qxBqO4K5crBmIqQZ9pwx2fmkUedHxgk
 219TuLxwzEjVHSaOTzY4o7v5RisGZ+pLEjYgZU6RmIhnJ7wKfHSW88M/UDaMNGDrWBuPulObbJj
 1QnIpEsLalLDktV4wX/fcrRP3jCusmwlrw3roabjlsJHCLb0fAW5a7Ffmk3ab1HV59N2G9ePS9D
 kkTOwv+xBfuUe2bs2n6AJbBAuST3Jqe+K8Gp6G+Dt7l0/ROFjvuxJgqSqDmTgsUlqu7jklTx3JB
 a/im+TLHfbIl5Dbn0uGM8azCskGv2z4DKqf/12Aw==
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id
 5b1f17b1804b1-4bdcf8d6febmr34766165e9.24.1797940835324; 
 Tue, 22 Dec 2026 04:00:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm161109895e9.1.2026.12.22.04.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:00:34 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:00:33 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: ad8b17edc768df8c9598070afcb4972e2fac0de0
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 12:00:33 +0000
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5d1aebcbe68d36095be92bf46cff29ae0a313e93-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfyXq-000000008K4-15gd
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Free address lists
 by DNS cache ownership, not --preresolve
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7794080518513292861=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7794080518513292861==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9VdHKsXkL5M="; charset=UTF-8

--9VdHKsXkL5M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Steffan Karger has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail )

Change=
 subject: Free address lists by DNS cache ownership, not --preresolve
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2180?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4b07d=
bc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2180
Gerrit-Patch=
Set: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan =
Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Tue, 22 Dec 2026 12:00:33 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--9VdHKsXkL5M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Steffan=
 Karger has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=
=3Demail">change 2180</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2180?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2180 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Kar=
ger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 12:00:33 +0000 </div>
<div s=
tyle=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:=
none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--9VdHKsXkL5M=--


--===============7794080518513292861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7794080518513292861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7794080518513292861==--

