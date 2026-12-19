Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F51E606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 06:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JGxq7mC1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e+lhww1B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Nzeh6Ol7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZvxmA3mL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yNUWeFhoJR3Rie5BYZ6TUxjWRufFgKfXW/WXhN0nOn8=; b=JGxq7mC1IKlGwu4lAZjEYBKE+V
	sHq63n4ZH2AyHkcorfe7oKTHTZv5lnefs2NuM2m8TYWBmQnlMa6EUaNfqrYKe/IsQO4W3KHTnSuC/
	IxRfHoUhQN6P4T8gBF2HmPawxyqYPrVShLU1Re3jCXijYZwEzs2CQb+qETHXqNudPyng=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeoPr-0000000038K-2ygH;
	Sat, 19 Dec 2026 06:59:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeoPq-0000000038D-3gRu
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 06:59:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C65dBoFLjWqzguxq1km4sUB+L948EgvGFMuX5LrBUww=; b=e+lhww1BD+mWxR+SAob3FHGbt6
 n3mWw7UGsmEQPZFBQl99r8olrvk1BF0W/ViUUNshItiQ0hucFSdLvEVZ2PdCZQN7kLCU2+iouDGpE
 WiGP/GAnD2L0cSJyXGGaVgQgYM+lA2FKB/Keqngt03IqxxokYc2zLsOxXs4RzhAB2ldM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C65dBoFLjWqzguxq1km4sUB+L948EgvGFMuX5LrBUww=; b=Nzeh6Ol7SlHs5hoLybarZlvKCY
 vj806amvR5ccRE02h4mfb9CmFyxzFmqzsIQSqgBIp/RBgWRwEZVJuFfHrO0ZbprjPQwrPdexF7S9m
 CMbNBsYdayI1cgTAlo9qYw2UryXjR+7fXvgxnvikZ0yUPX3JouFrWrptICqKIH99vFGg=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeoPq-0000000017C-1GJL for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 06:59:38 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so18289415e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 22:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797663572; x=1798268372; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=C65dBoFLjWqzguxq1km4sUB+L948EgvGFMuX5LrBUww=;
 b=ZvxmA3mLF9jNt4wFbFIV3R4tKpwW0B7+UopEvWH2B30RCRBKQ+F/Gk+/9BczII7PIz
 4eRjFu5K9ArtBv2uBy2ODQNpWj+l0WTR6+2TDM+ybmJpaiMowhzfwB/pQAyeahATXftM
 yWasZ/hyTWWoUBfxp7AxnM/Oo98lvgMPFnALnKDIq9uMORKXhMdroygS5ATZWpdAUpiy
 7BuE+y8qpVTzO5C578YjUyYF/Nrq6R7tVbme+oMRedTQq/X13MGHQWhoyWmPUnL0O2b6
 4t4G1IC/elOw1pykJelJjZwX5qxo4/LCJTxy/wKgFuw/6xki++ufcFE0HZjGCiX7B3pH
 aBdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797663572; x=1798268372;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=C65dBoFLjWqzguxq1km4sUB+L948EgvGFMuX5LrBUww=;
 b=iPkBSDB15LwwIrOyara4J39Sw8+SKh8QpeV2ss5N+Mx4RbGy5rgq20WuQXRx2osWmj
 +CEx76Q6BhsGN2ENdg7tOEg+fd1GcvpsMHCmrhApSQrGDlzJcgYmaH0URqak/36xPD1J
 fyT2mceYRCACpvVf1c/aIoTaOj8+Pm6RrPlsJuCN+CNQb7KqUNFOpfDlwVBMhvWw3YoP
 NXSiGfppYFdHxXj9Vhlzfo2QNRwU+uLb6+LnyGLG5um6MlOHMWHgXpFU0Jn7Y9iFpQQ6
 o/ta7G1A8RKVV9Iwsa+TEcEKv5ydMx0zSwzeYaqdxNpYm4YBccarCTo6XVxk3Tp9cRqq
 BFjA==
X-Forwarded-Encrypted: i=1;
 AL+hErH4QgLabbwZR5dR4XJJ5eCmvC2881t2a8S6i+gDI46DFkKKmKrCixcaPrEauvxnbpZ7ydGoncwQOPPMIg1Y@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG54f6mfx1Zs94AWen82Fje27OIsPDR/kgx40PLpUESR29Y7tMY
 PkP/s4ArxanFJxkb5BuMYX/JPm+cTPm7eTi2+MSBxKRcWMwkU9vfIYqXWFlvBlg688dlJIoNRtB
 vHIdRGVl1IrKOHIP0x8RlKg4MN6EHB1odnBJmBHc02R86JLv/m3fG01fufWWbeweT8bGN
X-Gm-Gg: AZFdTZdw8OPoHQPOhQI59HkQxTiJhkIz8NYFciyE78EavE4z+MakBvAFS7Z8oCSUKyu
 fmKDB/RM9xr5mTuLhPlZ1NBJ0lvBqBhQGPnV3yNEmEKHOAhKXW7JIvWUCZfZrowhUhsAFFxcIUs
 Qi1rCckn6G5bEIOGUrAug9sgGScC1fEmbhuJ5vrpd7+zkZkmnF9a+qqAMZksLlRgRTgYmTWBTXc
 uYKoQT3orJJlZ29iosXKk2vDVE7Yjmoh1Lx2JJV1B5/U7uyz15tE+XPMl99ozbcpWC/Bxh0CkRo
 zBWvvnoOHux0BQFpaa+x4jdqCEySns7NlPN5OqEPDdhCfL37ZOSAdSen7OY8RVAOpIziDVbceM9
 oTrSikkMbK56KhxTgJCOeVAXr8FOM3vd9tGdCyISd4oGQN9Z+8uTTGM5S1iJlRoDOApjDGFRKxP
 xJ7YsW/MAxItlhOh3Ez14l2mpqJQd6CzU+NFKoS0hB//AUWTZVd29DsvGd4OW+gXFOWHHjEjadE
 Ok2vuoyDFX40VCjOvS6cs7gw04QWZ3DkvakvfhQHx/oH4UlBEC4dmNJVIDt5X1+yk7InkW9Yqd9
 450v+gCms8+NpBhGEv2a/vfqHnjqF5TbYaVzSNkikhwtgtXIVrvHeld/vhiVOczYlJcomV8a6f2
 NXExjlWuTRYy9XFjHz1/w/VYJS7NvW6C+0Fqa7xJiRRGOvsQfgG72qt3IWeJv/5LSM2QFBhljtm
 MQOleSjU185E6cNl/zhdH6D0TCAdnId1WX3kVVJQ==
X-Received: by 2002:a05:600c:3b8c:b0:4bd:96c1:5643 with SMTP id
 5b1f17b1804b1-4bdb28b83f8mr7975875e9.29.1797663571647; 
 Fri, 18 Dec 2026 22:59:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f460ecsm1977523f8f.14.2026.12.18.22.59.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 22:59:31 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 06:59:30 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
X-Gerrit-Change-Number: 2447
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2447?usp=email>
X-Gerrit-Commit: 110852cbbcb327cd5a345b7150b165933d9a7417
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 06:59:30 +0000
In-Reply-To: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
References: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjAzMDAwLkk5YmE4ZDMxMTcyYzUxZDM0YjE2NTg5NjE5YTZiOTE2NjhmYTIzNDZjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bd95bfa0c26f43b71dc5001d8f27dc76c891036c-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeoPq-0000000017C-1GJL
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_openssl: Have
 OpenSSL clear the received control channel plaintext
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
Content-Type: multipart/mixed; boundary="===============0529126609716322660=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0529126609716322660==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="V//FLS6tw/w="; charset=UTF-8

--V//FLS6tw/w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Hansaem Wi=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail )

Change subject: ssl_=
openssl: Have OpenSSL clear the received control channel plaintext
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-=
Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
47?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9ba8d311=
72c51d34b16589619a6b91668fa2346c
Gerrit-Change-Number: 2447
Gerrit-PatchSet=
: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-A=
ttention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sa=
t, 19 Dec 2026 06:59:30 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes=


--V//FLS6tw/w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail">ch=
ange 2447</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2447 </div>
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
at, 19 Dec 2026 06:59:30 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes <=
/div>

</body></html>
--V//FLS6tw/w=--


--===============0529126609716322660==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0529126609716322660==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0529126609716322660==--

