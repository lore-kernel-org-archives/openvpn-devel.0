Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF01C606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J7sz5WX8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=groiOIF9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k2JUIRN3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=deqqOIbG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P4Br94MxjuH5vlto4ZXLTeX73HCAB8i07Kd+MJPCUgI=; b=J7sz5WX8tXVVSxfI0IReumGbW+
	FVnoi6ivay08u26ruf+FAkH8uIuifABghGpYnbDy76NkmDQyGfL3s8wktwqr86y7oEc0IJ+6o6x+A
	dII2S7n0lqXnnhX0cKUS37x4RwZ+oFxFpVn/BZLFdEw63GJMv3cVfYDAVbU7kBIjE1/s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaHrP-000000004qo-3qk2;
	Sun, 06 Dec 2026 19:25:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaHrO-000000004qh-2x3T
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:25:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sx/EZEI+f3bu2bvVeUwvr3FkKdxzTFQKlmpNlpevPF0=; b=groiOIF9v16QAMbni/VyLKWlUY
 XuAHwMoYUZEiQEdBJz9pVtmF0Tg8dhK4kJhnVQSnRi/gEY25RHg0GG/htJ1BFR0Hd1aj7EHPT2mKv
 OqPbEIeZw9mzqcqwInC+2RoMv41ZwE/vvXKniTTXuK9Sl3NM24gbHCZdz5ibGlwG9zY8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sx/EZEI+f3bu2bvVeUwvr3FkKdxzTFQKlmpNlpevPF0=; b=k2JUIRN3qSvN2xKPbinOZiL+PW
 LIP0tx4c2PZSIxA6asRYoLzyjox3ewOekXNiYtesjrmJZLOw1IUi6cxWgUbVUn7ijjXoDMYgp98tJ
 1i3S8Ts8A5HMVmYJsHM6wzWKHLT4FtzmywXCtO1553W+nwmxUSg6fm9TpelW2kHajuwc=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaHrN-000000005GX-0WOJ for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:25:22 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so1724462f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 11:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796585114; x=1797189914; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sx/EZEI+f3bu2bvVeUwvr3FkKdxzTFQKlmpNlpevPF0=;
 b=deqqOIbGVLz6RL2XJ2eBdvuOu/mHoUvB7GipAjyv+pFEbVTR5Wf2XjYWmeNacTWyjP
 +PdROG2QR1lUmXIspWzMIRNApEatB+IE85jU0hSFe/OKgDQv8rsx2VeWc4YMH/0vn3Dh
 1gJUsz4dgWBvBP3cDu90asLwLyC8Uf8oP3MHSwacpKGHPr0MHUIMWhBRrDH5Ku7z5ec8
 35aADM4ZiC+jR7DiNKdmQQaUeL2DW/tTMBsWX+oJSTZub5I+1Ud56/5w1wMJvj3/RrW9
 EhTVzkCsA3qU8JhfgYG8s9Fna6L0oofk3c7+bY2iUciyE2fbwJMzKRpykXt0WzcXGpnp
 mO0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796585114; x=1797189914;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sx/EZEI+f3bu2bvVeUwvr3FkKdxzTFQKlmpNlpevPF0=;
 b=ezChUHr0oRyhYBpU2oOoY9HNrbWEwR/WP8hJvwGK6ExNMzXTkbc6BT9H2GMXz9VhLi
 b8pFxm7oUbKH69JonY4jSC8cYN/T466TCpUHgbGRLzO4omGqYCsldqlXWx0joDWigJgG
 60wJArgckofzQMJrdkRAH8lXyVIpMxXxhGGTsO7D+m29uhjJf1mFogZ4Bc4syY0EF+xU
 L5wdluB9gpvYhMlHyRjFN8q/6kSBagrO24d0qNndR148n4k4+hCLDPmxMA9MBJYwsb0M
 7xUGkj0tODNR+FJRC5vGW6BsKkEcagwgoNAg92xImKX7LtmMIdXbnuNdUsFLQG4u0BnQ
 qdwg==
X-Forwarded-Encrypted: i=1;
 AL+hErFdX/qyiaZVAXX/xHy4VCtalyoExridupwzhAqWV2dwcJHIAgnQF4WUUoIAFcd+vUVFGTRm365Iv1f4UOub@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8c28HXChHmXDZkgSjOfiZMLD9mdFxxAWZlecUUkiWRSB36Oe+S
 WiaH7PvBkz1rc9gwDW9GTj5euwA4Nu+lI//cn/4jp3H5fx7PACRuaSCiEzRwK/vxmirpI20MgC3
 +kkqs65bNK2nGawRAi9Z1Y4PrETZQixKmYfvNDdmwYkWSG1pEdw+ygpjN8tkWSm6A1z00
X-Gm-Gg: AZFdTZcaDJrMHaANpsg+sN1mc3644nInZ+vABUdvul6xnfxp9c1Thza1jO/nX8hOcCz
 XpLp35k7K1pyaG3xaJn+PGpEpePHeNm1Tjqll5aJ1p8xwDmsL/smz7YFLh33nurP6SPeuU0q4qJ
 jNLvNNYjcCgB8InQeduNvi0UDoGvnpa60Eo3zn8+toG4VQW7XeFy8cRedlRlvlnmZ8jpDUdhFYz
 mVaN4d+1my8Ie9RGuGIvu0RhcMyQmJAmtoF9axNapBZSTF6YmB9/YUzcE1XrxLMuYso5TPDfklW
 pyoeUlc+/hZJUrjcxEyT8ClMFuY7q2/qIMDoq2KELvu+hLdT793VgNmAz64YomW39Ommuvo1ujo
 DCpsKJT0KfNvrenzHp3u7USaU7/ZTTUkwmkGJDZK8tKZkOSopr/zZMAZLLGWqbKkY12NfsuPGz2
 88Pmsj0wHxF5Ko+WXBFKpFpL6uJg+c2DN2VLPlvIXnBfM6933ncmzzHBOD9h57kgzEjDH4gPTBi
 rNBn1xfWLpio/M5zx/yL1DWhXwYn4jqxEjM9NrEXDHXinzzXd4/FxeA0azCcLFkdrySm27SywBK
 l465yuOXikS1OK2NOLxFUoIBpWeBUYut+T5vRFm27r0hRFiMmOrqEzqLbPlkfqf5aOiE2kB2MLn
 YDVBJ3OWReubFxSqYZw+BSb9N27JmmkVh4hs3PwbHYeANSpk2RvoWNkDC2fHZUg8iVrloy1fHaR
 suVV3Rtg116uFOOg==
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id
 5b1f17b1804b1-4bbeb8e0e88mr153974845e9.25.1796585114424; 
 Sun, 06 Dec 2026 11:25:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2a0484sm229277985e9.11.2026.12.06.11.25.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:25:14 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 19:25:12 +0000
To: Marco Baffo <marco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
X-Gerrit-Change-Number: 2360
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2360?usp=email>
X-Gerrit-Commit: d126bf6523147d534a5f6f4c31ff989476cd733b
X-Gerrit-Comment-Date: Sun, 6 Dec 2026 19:25:12 +0000
In-Reply-To: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
References: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Nzc5MDExMDAwLkliMjBmNDk2NWYyNTQ3MmY0N2I5ODk4MWQ1NGVhZjRlMjI2OWQ3NDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9b2f0ec5e153b45b22cf63f5c6ddcafc09b53876-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaHrN-000000005GX-0WOJ
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: preserve
 local DNS across PUSH_UPDATE
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org, marco@mandelbit.com,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 heiko@ist.eigentlich.net
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3893756724547064054=="
X-Spam-Status: No, score=-2.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3893756724547064054==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MVRL+I2KE08="; charset=UTF-8

--MVRL+I2KE08=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marco Baffo=2E

Antonio=
 Quartulli has posted comments on this change by Marco Baffo=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail )

Change subject: optio=
ns: preserve local DNS across PUSH_UPDATE
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review+2


-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269=
d7408
Gerrit-Change-Number: 2360
Gerrit-PatchSet: 3
Gerrit-Owner: Marco Baf=
fo <marco@mandelbit=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mand=
elbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: Heiko=
 Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Marco Baffo <marco@mandelbit=
=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Comment-Date: Sun, 06 Dec 2026 19:25:12 +0000
Gerrit-HasComments: No
Gerrit=
-Has-Labels: Yes

--MVRL+I2KE08=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marco Baffo=2E </p>
<p>Antonio Quartull=
i has posted comments on this change by Marco Baffo=2E</p><p>Patch set 3:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">View Change</=
a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">chang=
e 2360</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2360 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Marco Baff=
o &lt;marco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ma=
rco Baffo &lt;marco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Comment-Date: Sun, 06 Dec 2026 19:25:12 =
+0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<di=
v style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--MVRL+I2KE08=--


--===============3893756724547064054==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3893756724547064054==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3893756724547064054==--

