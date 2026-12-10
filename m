Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03BE606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MHw2P6U5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dD0Z55mF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ec0IZ1m0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eXv1T57j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+H8jzAoyL6GikOU9A9JOZcydTUZJPS1eG30eFB8oiJw=; b=MHw2P6U5fd8sJSPjNmsogjbGid
	xNmkBgsTdhW0RkkgBrryW/1nSOkuyRnzR1a1RmDbBOm2b0vdyAeyYUPUZm4oL8kLoi9qUJNX8ekaH
	9ikIj2xtoyOcNPmrSdHlJJZXLfVOCQldIqMFCuObJeGqtVpahdCxuk4ZXRFLSn+rl1Ts=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xblwN-000000004lo-2UnE;
	Thu, 10 Dec 2026 21:44:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xblwM-000000004lh-1Cud
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:44:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ptwZXjyzVo13Z3apRT/tyt6lHJAKVD9dSK2VJnr7WlU=; b=dD0Z55mFikXMtBu0yYVi8gvUBL
 gZhdEMa0w7SFo40YerQD6VRBG9cinW3so/YutjoHlVbek1v7O4rC26YC5QpouRsNpWZOr4efnXAvF
 ZbJhTloVqRu1VEaMT8/lSoyyhdU07MQ3ZiaToFRbTvstvqegw0P1NrM51Yic6shaxnwo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ptwZXjyzVo13Z3apRT/tyt6lHJAKVD9dSK2VJnr7WlU=; b=Ec0IZ1m0eGMMFPucFMBuE4kbWU
 UPOa1budxRyRQzq5N+RBROnaAg99P2EMimuo7Rs4eWiffWk/Nw2MhaTH+NJpPPy71uR3TSnuSfMUW
 yqwGuyTx5mlsHQAwsGfDRu6qwFkLHlZ1BAiaAa7ae68XVY77VBpdanz59aWYI4ek1tPk=;
Received: from mail-ej1-f48.google.com ([209.85.218.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xblvw-000000006ab-2Xdx for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:44:38 +0000
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so33203466b.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 13:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796939046; x=1797543846; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ptwZXjyzVo13Z3apRT/tyt6lHJAKVD9dSK2VJnr7WlU=;
 b=eXv1T57j+w1JUI8RS0leiBQXKnxCmLm7wJE7DkgzGx90Rs1B2A5oUkARtGtwtkyG6F
 F7Imqwx2L9QQ0W3m0AqR1mow8FAx4CBrPwDAyOmqBl8R1O7nV/8nm4Ag8ed+1PKA54gc
 on5QEkVwhhJeulIjns5Hdg/1lJ2+Nijyw0Jxn0XOsAd+1IkeMUySiKLpasiGNqBdjNI7
 qAmLD29onMq9yltRtZ1WdGU9YW/UUs26Hsb/wXQWRVnK4cWQqTXKLkIjm87pYbn6c1WJ
 sw0SlBfyvAabw/8LU3l6cjWIPXlgXGTaqFvaNpiWYK8OXzUly9RmkSaECpP1wnVV89fa
 466Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796939046; x=1797543846;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ptwZXjyzVo13Z3apRT/tyt6lHJAKVD9dSK2VJnr7WlU=;
 b=V2KOY1WGV+Ap2HMd6IJZkl0K8vgwyY1B5ztOw77ZuCivejqRqKGE30xpeLIF92jFaV
 9WsuTh2sVsDPkNgAvE8a1c2t4CB2oMPWIEkgXxT+VqiV08favc/4Rb8gou+DlyGSTBNf
 DVmKHGy045CrHIQWWFBQEDhevxbyT1o3wgk3mk8ebosJE+UU3OvJif91DhwmdXWGd59S
 djlwPzAO5Yaxr8WXFfLa6o89pgT+iWRvRtEQL/vAxwzxxxXpTFNho6VllKV7DZwr6bMj
 +qaojYYQpLZL2aY9s40SMw0d3rYvAOCo4Nc1eJL5uviF1RkSzxacp1/5kOoTEQMtfSbk
 td+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH93bmaQT/hr6PmZdVkbCUH59FncHGnnWdgNd8pzXPrbNa0xg4TTcVEvaS8fbav6WH/fOVVZpuU5pq3nW4D@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+oBuLhiF4B7vuStPviEawAR69OcR/hSmRHWlcTZxTIxwZsGMBg
 /cb+g8fb9c7fM0spxfkkN9y8KwNPPDlyYf8eQBwRY0SY3OUmkWdVePplXKc+GkLLkMFZ4D9XXoO
 Xqo3SncoWFTybc4bsafVKJTAJTAaLAoRKNlABMIP9PEtsoLvlViXBo+5S3/00QbPKWSQnCKAg4/
 Dui+jYfg==
X-Gm-Gg: AZFdTZeKA89/0hJuatV4U6wnNB6jAe4JcxSj9632KKh+QhRqfU+kOTxKpDBbUiD2qy8
 0HoVKjPPGq4jKLS8cRdQQ2DFlUvFiHh0xyTMj/GOE4bASo6wnERSGU0wYqUV82T9Y9JCd252ZK8
 wrCz1tJYGzbsOaeI2VPnzHRcSxQqC8Fvq4B3Fa0402ztA9F0NZ8G+r0j6D/woLfueZxd+XNNZJX
 k8FSs9IndCld3Czs8v4oHufKz0T9BS88S+xvv5SRGWNTCS7CybqpXYl3gf5MqYIv5RpgTORHnw9
 jeSl/gYMyhyM+QqVSBtSi1fO7sf8d4DcOJz/04iglO26JyDohmjhp02P6fs+UvdRLifgXqEBe/T
 MjOJjRtgY7inuM3/CCzpBAOs7D2aKJdhlmERq7JNjWbTcuZnfKTJze+EjIKxZ5lbKcaEvvK3X2B
 MVj4mVmTSNFgCbnWZA+iAy3+zXGU3gZjEV1MMsSOus6feJgHqegMzo5Wf0+QyvV2neJj9t2zDOj
 80RC+tVEeWDVa/Zgs2xiu8kB3ZSkcI/Qb5Lis2BW+8jLrTIQXDBO6y8XrjcQp5w5bGHGqVkLovq
 7yXMlzoEiZSTFPGM3DtPK8Q9FHqdKjV29SlgRBXu7w30ut0l1xy/btFqzmv9SoXOvxKFGPX+/LT
 UpItiQT/Yt+WqLCi1CrdiCxoJg5EfhrBAd/yjbwmn45Yw9K8ARQIFpGgdnA4LOOB1ityzP/F4bt
 onofLbbtL4E0aEJcI=
X-Received: by 2002:a05:600d:4447:20b0:4bb:d92a:6d9a with SMTP id
 5b1f17b1804b1-4bc279f7fe6mr8080625e9.10.1796938567328; 
 Thu, 10 Dec 2026 13:36:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae4e83sm8599435e9.3.2026.12.10.13.36.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:36:07 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 21:36:06 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
X-Gerrit-Change-Number: 2392
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2392?usp=email>
X-Gerrit-Commit: de1dd87b7ca182beb481583af77056239af81c3b
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 21:36:06 +0000
In-Reply-To: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkk5NTA0MTdiNzg1OTNjNWEwNGQ5NDExMmUyMmNhZTIxNDE5YmRjNDI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4ceeebf8db9f3977734c6c46c9e498758470602c-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xblvw-000000006ab-2Xdx
Subject: [Openvpn-devel] [M] Change in openvpn[master]: event: clean up
 function po_wait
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8226563714748181265=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8226563714748181265==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="uCznIKMOIM4="; charset=UTF-8

--uCznIKMOIM4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail )

Change=
 subject: event: clean up function po_wait
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I950417b78593c5a04d94112e22cae214=
19bdc425
Gerrit-Change-Number: 2392
Gerrit-PatchSet: 2
Gerrit-Owner: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attenti=
on: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Thu, 1=
0 Dec 2026 21:36:06 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--uCznIKMOIM4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=
=3Demail">change 2392</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2392?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2392 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026 21:36:06 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--uCznIKMOIM4=--


--===============8226563714748181265==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8226563714748181265==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8226563714748181265==--

