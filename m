Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCC3606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 06:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZUkW46pP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Xgz4UJM1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QBKGhk7S;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LCKZ1RY3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gA5e4+rarJZdbMaOe3qUCg69Tmqgs66TyFQDC9Xymy4=; b=ZUkW46pPmcjpqTbxgHT8cC3vQ6
	ycHckAJ+t+NzMj8y58cJ+8FO2cA9IkvP3PvIw5VM9GisJYm4QMy8fm2xrwpU5lQZq1NMpLt6H/8vR
	i3daz5dvh8H/2+VRXRsHQMwvNDQUREq/JMG/0REBLk4qhBUVQkKfX9HXX42ew+McAnVU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeoLw-000000002s4-0xob;
	Sat, 19 Dec 2026 06:55:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeoLu-000000002ry-1WZw
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 06:55:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WteF7L4U384QlJVsmYF4R7TVaH+Ku7pL8V2Mf6i83tQ=; b=Xgz4UJM1qiOehLyp+n6A9dSlAP
 SC9RHIXkNJe4rAmXGcMJM3iHMJ2MVlR9Y/J8m6hAp60vErIJMEBCP2tJpRKkScf+MMnJkINpwJHPI
 Ko7sXmD/OTAdhPngBcQil5I8FhFo1p2OBStZLg1lpSPPpAG3DxSjTHccaKoeCv7uf5AA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WteF7L4U384QlJVsmYF4R7TVaH+Ku7pL8V2Mf6i83tQ=; b=QBKGhk7SidZaiq95UHIizdbnO6
 F2xcdpoWVyqh+b5HGGXYRV4liSs7YodR45wQq2gdMpn1XL8DXBsAAWZ/qXxIOgGwMkHzKT6DLmtK5
 jsW2bGGEwrKUfSXeQ7yJVIxqqxHiFFOwDwRJiXjeDf5ci+jwAiZOpYM4Xk0J08ZVLTt8=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeoLt-000000004XS-1B7R for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 06:55:34 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so15412705e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 22:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797663327; x=1798268127; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WteF7L4U384QlJVsmYF4R7TVaH+Ku7pL8V2Mf6i83tQ=;
 b=LCKZ1RY3/S8utwk49jOKmD2xMWtPxpRncekNYgiUbogEY6NP3VLrhQMIHnMHpwWx62
 wOYwvEi9hDA0VxikVHwYmBkF0cB6OveihBxgqHmGCLEU8g84V+VDbqsfrKbMFFJcOxqj
 Om1rZDgwY8h//UPwmdBedm7+XPL0Cpb6RoeP/B0lnpYyYg+gA1GVr1nI6YvcDf3DCuSx
 tVBKReLqys4WDtKGiAui1Umoo5SNfU8A4+b6pRPispzGwyyDSjkpP4m0a/fxRwBH0G+9
 CsVaAoV1+6rDItH0VQ/vrkKezbXFqEW7EBfX/BzbkCS1KgBCXbrBGjFecZRfa1CVtvGf
 c82g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797663327; x=1798268127;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WteF7L4U384QlJVsmYF4R7TVaH+Ku7pL8V2Mf6i83tQ=;
 b=S0FrhfXx4zvbVdOTLHyiiIip7O3DGeYdG6Dy6wcu5tCLJHT0ZSV4cM7bqFX/68Bpxi
 XXxeqmdJLdr1mybHUCEd1Fo2ucqiI3sgrpx+UF8UV+mOiMvAjvtDzRoCeLP3nX2hvhk/
 zKMPA9921VVG1i+8V0T2jPndKsj5GAAboSZvY290P/BFL/XTUWngxhoKKyt7recrZHSC
 nhtGM6MUoqi4D8VqlHSYAxCPM88Rl5031zlfDuG4tBiRXbmumMwzhpYY8PRPhs2rNTWy
 L0kihKf+SVludRITsSTX9IyMH9igBDPmXluGE/Kv6Do47RjWlr9eAO6Bsl5puBaEXUsf
 Be8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFKOfiEoLt4ScSjidw9dg/yn4p+yf56GO3xY/Sadsfe4zmfsv95KX4Vn3GpDmCwMQv/dkvsc+kPei6nV739@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEVtVBTG3ZGVdL8Voq0/lCZQ7G7ARRxoCLOOxJjMbbhwnez6GzQ
 7CrQ8NXvLeH719hnR3aqQiCg0IkxEf31zCnHmBPy2Ve/+9JtaIk41mmfymeLz+EPEMu1XXZIMt/
 9DGopZFsqEtx8EIaezbrdfZhRrlZ2WRA16FN8yzOl5PLvGo4ohp9PzqpdL4T+RdinR58vQQYwyc
 AekqEToA==
X-Gm-Gg: AZFdTZfE4IIrsuD6BL2MXzXZ3KB3CE6GyFxL5+0Ykj81O0drFb62D6mXOYxtDe85uXg
 59CA6abMu7EKrLUaFQZCC6XylrexhcMMr7KSPVDIs9kOcjCB9gXOMAKy/REaN79qc23XXZAqzGu
 leXiVq4bSCMAtux2C2VrFwRcTOjdjUzraDYKnxK6tdVGajfFrAMs0oYmLiCpNJH2rn/yjUmfNY8
 O0U6aG5bkg8i1v9MwIvYyOJGVHExtX2wpSbVNJJdEn0B+0RHOphokyT2CR4N2A84UYqh0TZM3IO
 Aa1brCRJ+j9MWbCxGxTfJUqv9oEuH/0NcXx4sB6G25Cn9beiNS0i3hCrPfZsy6BHRqPN98UAWEG
 kg4dovefFRcgRfuISVbLht1+VHKp0anN0djL+bsSFPB+hVS7q2wVAkDXxKbn5akv/9bqginq4ko
 u0ym7DH4biCFUQ7F92XtksLo29Ibj2jJ2sLTJMFv91Qjk9ZsWf5Yr1Hxh5byxUXQ3XQwCRis8Hn
 2Wv9n8lTyMRkzZbpioWL9gvk93r6PQAIADOxVXQhWC+6nJnv7PlmaBJhUm+09YuCTDRxG8ZK9VW
 amcyGgHvJ+xSzqKMm+/gYR6Xsxp42kZIrXmuDiGAAFO2Tv/PDqdC0J0SvjjD2vmiRuDmIzOXROn
 3iRA6Jd+bAI1dSYZHZi+sk74fUpR/oWyaOpSumwsGmHwEWh7jmEpHFr4mOoEVdwl5CWEDd3Bkbo
 jMUFQ9bULQjXDZk/Dt7y0Hdl1lka2jJkmYE4sloQ==
X-Received: by 2002:a05:600c:524c:b0:4bc:366c:3a34 with SMTP id
 5b1f17b1804b1-4bdb289b53bmr7631735e9.14.1797663326143; 
 Fri, 18 Dec 2026 22:55:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm69830295e9.2.2026.12.18.22.55.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 22:55:25 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 06:55:24 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: bc4a2af186b41279f04d60b04eed8ccc8626f580
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 06:55:24 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d53232c9b7909f4272d1467177daf773a231058e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeoLt-000000004XS-1B7R
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Read credential,
 key and config files without stdio buffering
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7922173206841898249=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7922173206841898249==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zbtqciF7qqc="; charset=UTF-8

--zbtqciF7qqc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Hansaem Wi=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Read=
 credential, key and config files without stdio buffering
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa01=
0430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 1
Gerri=
t-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attentio=
n: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 D=
ec 2026 06:55:24 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--zbtqciF7qqc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">ch=
ange 2448</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem =
Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: S=
at, 19 Dec 2026 06:55:24 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes <=
/div>

</body></html>
--zbtqciF7qqc=--


--===============7922173206841898249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7922173206841898249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7922173206841898249==--

