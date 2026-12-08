Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7933606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dGrYU6bA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hWt7LNae;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FT8yVaNq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DOXK2Izi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WvUDu4pSqfu0Wd3Oz+esu/GCehW7CzNPJFbH1WKvkTI=; b=dGrYU6bARRTzl5BxKx6OpI/p23
	bXBU9fj7vR2EC2X4aWo9G5fLx2yTdYCr93IViXO+hJuXX2by+640b3GaGxdaUnVlyIYXVF30LIK62
	euJJDYbXuNcpnbq/Ptk/HUMZTEiJu+eHocYTuJa64es+fxMH91ysflN2e6pX2iAYr2So=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasUy-000000001Wr-0vFj;
	Tue, 08 Dec 2026 10:32:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasUk-000000001WE-0Ku3
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:32:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=riPU3nT9qC99VhRVbLdN+N4rXHccHVn+ZbVJgXZ4ZSA=; b=hWt7LNaeUKBUXxXsqzA1r2no8I
 gx3zU0qcY6HM87tybPg071dX2HPY1UdFN89GVwv6fxcU4M+8m943G4qL9cscZYTh+XO6Wf3431qpo
 ZFpZ14YjyyzfzelrnRQk5Typpir78B3ef/Ktf0KHrkAIYxwX80r4STITigQY6VzZSPf0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=riPU3nT9qC99VhRVbLdN+N4rXHccHVn+ZbVJgXZ4ZSA=; b=FT8yVaNqrZuhNaR/th4Hbuvhfk
 ibMtrKaaHcCSOsbjUWYEdJ1pRTT0+OzihdPe7gSGBTvM3gazLApIFaE5IaFcxUkUh0879ewvJ5fsg
 Brr+PvXuVvsDAMhgD/nw77FKH2uL4XB6iX9h/Gjizrcb2/YTeSKU3/jvv/DApWTVV8p0=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasUi-000000004BZ-26Me for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:32:26 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so45085365e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796725938; x=1797330738; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=riPU3nT9qC99VhRVbLdN+N4rXHccHVn+ZbVJgXZ4ZSA=;
 b=DOXK2IzieVw2p2npt+zvim2T9ovhCSnP1J/Q8HhXyGuif7mtCQz1uZtc4dHoKprWZN
 v6uzNpfFCqA6Bu/w1GKl5yug0fYcz/iwMGm9l98oJ/BXnpOxmGZP/gn8f5RI7+92KBDa
 VBibXCaxz1GtNYUzyyrsf8UY/NDEdCmaFFS6n650ZOZiNz9REAtf2WiVjGBvwiUFT5yy
 5592y7B4ck5FGoCJSOvmT/uTpp3JZOx1CsZ5kirD3brAqbFWN7ieqYPBqDUHitfWlFc2
 1nrFc4L8PR/1LeTlXxJ9i5kJ65JzSE4C84NMgjELd64flhZNPhTCxhJdkEb/WpU46Sbb
 LsCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796725938; x=1797330738;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=riPU3nT9qC99VhRVbLdN+N4rXHccHVn+ZbVJgXZ4ZSA=;
 b=pOXGT293TIxRkNB+N6TANzGLoEb7Dam4BlMum1WaGK5iB8t0RF70tpNXt7QY593tMr
 FxM4V0OviZ5G5lWQNGBjNmzKkC6z0eCE1A9XUpeie+iolyTaEVeyWR9TJuH6fZ7oG6WA
 8X2jCZs7n3EOznTAdZocxN+7p3+uyyKOrWJJW0bzWQC0SnvCa8tf9DONXhfOk3YcRjFs
 dtUe3SQ3MJfHFeANFEhG2Rx33LFqJKEYw/SD0JLViX91Xu9YmC0eXeMr3dWnYWoi6JZn
 AUJUVAapyWu/ryJAjo4XTbxlRS0vcYJt2vj4V90M0NlirzQHkCkmVwnFiKRwJOvk/9ob
 pefw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBy3Rh7vwKsABOL528wkcM+d7TmuoSZju5w/nkKHs8bhxp7OgSYrFhvDQQIDXkD3wJmH4eI7KcP0g7/qUS@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8hkO9dB1NdNxw/8pFY3fhtumefLxTh+U9L2OD2dAS3JmaAYqsj
 Qtb4l5oLSi3IHZg6FvHwJjgzM2nSbh5HyjXAgrZrb0BUabMKaLTK+ab60YVyH83G4xKXAau0Usu
 JYQSPhHcwUtePpNH9RM+HnzFw9Vm5zTsieuoItwavfgTodHR+o7lWcaVmUClkv369iWH4
X-Gm-Gg: AZFdTZc3ZCHRRSd1IqInlYbHzSdUL39HPCaxYekZ4JE65KfpSZlY+m+TdToFLuQ8vf5
 UtrGi0WMrRg6LLvRId6LF38RgTVBLR2xcBIzMtIVJTpitW8k6O9/h83lgumHwrBiRAq3L+wRPyF
 SjeZMN/Y4OUcntuBCX5gb50pCxy3RAneU9HkHj+HH7TfWoT5rxMBXeFbr2QmblD3YVKmkUMat4T
 bFGqBlXUFgGFpihaFGDR1aFpYlLMjgMTOecR5Tv4hBjedo4r2yaYONCnDf3otL0U3+RMpooLeiL
 6ysoD15hspA+bFBXtGr7owsLTrPp9c5q+wlm9H68mwSDcO0aWAakrsBQv0DauNP/2u3zS9t+zbu
 sfIFSg1gDNOZg46pibZJN1GI5U2s//c2b2hbOXjqPFoq6c5tEFCJXfn56wC1nuWHhmnMZQhMU4m
 ornRJQ9qFd0vQLM9JWW8FAAyjmsnYAXlXGaLHJIOiJjYUdFkO7CdX9OR/6lnQeIYM7grxmxOhdr
 Zs2xUcNU7zZmYFOreQB75NcaQPqCcpbuoPOQtW0u007pMbkLw+e9DKCkSwygt/DVorAgTVyhFu/
 FhFSfMW+ZFzQw6524vS+xz5mpjo+Gkc8G+VsggxWfWzAO1+nXcWNd+A9DLLb148oBFq1nReiGsT
 KEE8+bpbHc8HNkA5FG7fb8/eUzXxdRtt0uXs9dcWVNnt2nUhB+AL6vjYtqPHP/aFUtVs+uqVUKS
 XFbjhEo3AP8AJzxQ==
X-Received: by 2002:a05:600c:502b:b0:4ac:aae6:6401 with SMTP id
 5b1f17b1804b1-4bbeb879cbemr262243935e9.12.1796725937697; 
 Tue, 08 Dec 2026 02:32:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm32405308f8f.39.2026.12.08.02.32.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:32:17 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:32:15 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 26
X-Gerrit-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f
X-Gerrit-Change-Number: 1745
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1745?usp=email>
X-Gerrit-Commit: 1656c80d311599e43dfce416c662a59dd207b9d5
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 10:32:15 +0000
In-Reply-To: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
References: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklmMDRjZTA5ZDRjMzUzZjUzODRjMGM0OGY0OGY2M2UwNTg2OWEzNzNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fd8dc985c3d386a560b8ae9c345b50d8e90932e6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xasUi-000000004BZ-26Me
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Add client
 probe reply parser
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3333310625733961809=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3333310625733961809==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FRKdXx74l+0="; charset=UTF-8

--FRKdXx74l+0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov, Ralf Lici=2E

R=C4=83zvan Cojocaru has posted comments on this ch=
ange by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745?u=
sp=3Demail )

Change subject: probe: Add client probe reply parser
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 26: Code=
-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
745?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comme=
nt
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If04ce09=
d4c353f5384c0c48f48f63e05869a373f
Gerrit-Change-Number: 1745
Gerrit-PatchSe=
t: 26
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom=
>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=
alf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@g=
mail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-D=
ate: Tue, 08 Dec 2026 10:32:15 +0000
Gerrit-HasComments: No
Gerrit-Has-Labe=
ls: Yes

--FRKdXx74l+0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov, Ralf L=
ici=2E </p>
<p>R=C4=83zvan Cojocaru has posted comments on this change by L=
ev Stipakov=2E</p><p>Patch set 26:<span style=3D"border-radius: 3px; displa=
y: inline-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Co=
de-Review +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1745?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; pa=
dding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1745?usp=3Demail">change 1745</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1745?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: If04ce09d4c353f5384c0c48f48f63e0586=
9a373f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1745 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 26 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc=
@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipako=
v@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 08 Dec 2026 10=
:32:15 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></ht=
ml>
--FRKdXx74l+0=--


--===============3333310625733961809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3333310625733961809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3333310625733961809==--

