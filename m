Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0229A606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HTg78b1Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XLdRfeKT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=K2DYqxM6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KV0hwteq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zqhMGy+p9YTS21XO+9rCNExtHBlvtGyRH18+k1AtHo8=; b=HTg78b1YHGMF0Y1896n2GHBTsO
	LpCodPSJBQwho7Lpcfw9yxGYCuTea2tpQW/ptvPOj1cyhpOqS99fn+q/858E5G+iEU9Z+NlM2xfQ+
	4zN1+pPBFrKuq/oKZrpYrXzX71ZTKoGEW4clSEbfUFQ80OEwaZsRxXIntsw3juGH/ngA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgGZk-0000000007k-2nkM;
	Wed, 23 Dec 2026 07:15:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgGZj-0000000007X-1imM
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:15:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0XPVfepZDnJ+Xzio2qNQPKjFuKo0dJeEwF1qxzjHZ/I=; b=XLdRfeKTgSVQeanXC5n34xaCob
 gkLVq1milqMraYZVjZelp/ESsAU6Avb1IIAHAEpuroDUbDPFtUh37GylSuSN/rbQUklm3xnaETCcl
 MRC87PAUFF6Dz5hGOgbgfsYFUqlKTqvR7Lb/iuUVREXg3Mjgurg42dBhFlYHnuQE2JSs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0XPVfepZDnJ+Xzio2qNQPKjFuKo0dJeEwF1qxzjHZ/I=; b=K2DYqxM6QiofMZkVqf2TpJWqPA
 RwC8WKtaJtRQXQBbLjtFe6CXqSmtH1eqnzv6ETu0cI5M2jVtE/+DQNsGcXlW4vuaNSdf64UOtXmEk
 6hjgUYbh0FAFfbloLSh88moRsxHkRr59nS/a8yGvoy4lj0ncTyAdBQB9p9/8nz2fa4vA=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgGZV-000000003Ob-2MgF for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:15:51 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so157421f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 23:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798010131; x=1798614931; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0XPVfepZDnJ+Xzio2qNQPKjFuKo0dJeEwF1qxzjHZ/I=;
 b=KV0hwteq2gobXg4MpFPd8srrtaos3qS7jYUxFqk2dsP8Q+f7T/L75wk8xjqJqRjtmW
 mn2+CG/g/ckBUiAtFzwa9GFbVpX9ubPkciJQAGY3tG2nb2vYpHjnpb0/89rwx49Q0WGy
 vcRdgcvOf12ytPMgZ6YumW/GKQpNKWSccjHjLUVkHutFnJhuKHzbDjkKEZWOBc20dcOb
 7bsU6brQDAsUFxxDrreojdiIakGABmkjZGfiMXtFwiggynHqjBMktrkaLoDKN9dCrIDD
 Dku6M6DdBeUDBuAjiNqeW6EnEEGB8efENn6mvD9d0dYkzgCLnnbsgU8dqw3dQfQgg6qk
 cprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798010131; x=1798614931;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0XPVfepZDnJ+Xzio2qNQPKjFuKo0dJeEwF1qxzjHZ/I=;
 b=WwOutDMeBkT3Z6y3mlhF3mwrvnHUSjlK2HcIKD5zx3aTfLOXtJi7/c10zGGJtMtE/t
 1uR1nm0CtxpYBj6UADhR4DsTIPvtSiSqb6gxRjMqr+Np2mPIQYCSzNpEKOdXoMbSK7ok
 w8pQy8xUxQ7OVJAcP71ZZEQIVx24nf0pHx5Z5PknPCgXUEwyRwUiTFb5QLsHbnp3GZKe
 QQrwkbREW0U405dkdBKPvRQUogoHAmOvuVv29bKfAhYaZGmrOs7By4QGoydXPoJmjwFo
 Hu58Ii4ktnlCWfI7XsJ1UXYJYV3RXteBfxQcmdKroxAGZ/f9ZK0PtytVAeIYC2Q1oxct
 ndhA==
X-Forwarded-Encrypted: i=1;
 AL+hErHh93+AuhkO3fPbvfWPIXHxlQUDchozCbrN99pDZfD7SyKKQh2hkse0gf8p/smrJYaoNDKOZG1P7MI55g7Y@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHuIfAEA69+HbeMiS+ySv72dPnTTECQbgzi0ivV8XWcjlAx0PDV
 vLlDu3D1aKTLtskr77i9xnDOriAh+rZRjCS3JE9V5xhnYhABIAtn2fSuNGaUcvjkCgQCgXxKDlf
 Qr+cyqJMId3Vvz6zQop4vcsk4kt4hT//APwp/Ak9P4A6j4KHGMXhDlptat8q7/984DXS/
X-Gm-Gg: AZFdTZft8M+0W3mrQ7FpPXmGcNJbPAU9+/8GzETqWplWpWIF9E7vFNMqDmrDMzf8r3j
 1oUcrZOSUNgklUDasxZOjSo6/A6CJnzye54KaX1vMHgYqI6/2DrGsyvo9WgihaUkRC6hgMDe20N
 fAlxJ0hp3clBO2M3J8cZ7dF+74zbJM3wrfzSk5dytxvo4alIOWUGTzXc9oK2hI0llROOFEvWACu
 rEr4izCxAqfLuHqzRYz1zzq4qOaHng+1YV5K7z73LKjuPNQgnMwY1v21yYd2Tx/nwTrsMuWkPdd
 vqYr8FK4gMt+4n5U0ULp3gYzJWaxr542vIaBH5naiomMvLo+xt3g4wpxa5saOSwTuDIrkaf6Iuy
 0+xAX5VwvuEDwqBEtAMfjhZBGC+RkFPeaIslNJwlM9hJ8r8LpiMAojUah3Ioj9VAWodUtJF/e98
 5JiQnzC6FRqEmBHN68JJ+4bJkM26WDDBJsZ2HZOekb9nseLiLxD0jA25JBy9eSwMTaxyw5JIPe5
 fd3eeD2YdmvuniktIyAd3ELWO/xvwuGyOnDYUvfWCzAGu58E9u1rts3JG8L0rlZvjLelscL5pNa
 MKekOINGfkf/pGP5wuIePjDKSIWmixF4zhLwsU9caUnd2frLh5JSWsjJR7j2T55m424XQvWTppT
 6HOfkQeP/ewiM6DwvpPhnNaHCLgm28IBlCx7RsUNfg8Q6/2Xxje0+rF/jdcwm2IIrfhwR+b4kJu
 qTyMP6s8A3DnzKKa3d8+8Z1ALfvsBhlgdy2xOqQ70=
X-Received: by 2002:a5d:584f:0:b0:4a8:b60c:e129 with SMTP id
 ffacd0b85a97d-4f00dbfd037mr8549663f8f.11.1798010130844; 
 Tue, 22 Dec 2026 23:15:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1426d1134sm2120664f8f.35.2026.12.22.23.15.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:15:30 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 07:15:29 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 9484b0b208450f2a793900452b8a020dc123076f
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 07:15:29 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <11812e409629e973c788fbb15ec1e62553e4b142-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgGZV-000000003Ob-2MgF
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6504106020887000101=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6504106020887000101==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Vf4Ra/3YVjA="; charset=UTF-8

--Vf4Ra/3YVjA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi, R=C4=83zvan=
 Cojocaru=2E

Gert Doering has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change=
 subject: env_set: Clear the temporary copies of an env value
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Build-Reque=
st+1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745a=
df127847bc1966732b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 3
=
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan C=
ojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 23 Dec 2026 07:15:29 +0000
Gerri=
t-HasComments: No
Gerrit-Has-Labels: Yes

--Vf4Ra/3YVjA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi, R=C4=83zvan Cojocaru=2E </p=
>
<p>Gert Doering has posted comments on this change by Hansaem Wi=2E</p><p=
>Patch set 3:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Build-Request +1</span>=
</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Dema=
il">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?u=
sp=3Demail">change 2449</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2449?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2449 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 2=
3 Dec 2026 07:15:29 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCom=
ments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>=


</body></html>
--Vf4Ra/3YVjA=--


--===============6504106020887000101==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6504106020887000101==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6504106020887000101==--

