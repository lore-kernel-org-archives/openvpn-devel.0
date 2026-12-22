Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68E3606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CtnqT842;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GeC4aaQV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WCVN0rJ+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YvdS45+0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HJG2InJ/yrNhlM/eKXpy0CQJw3vv6fux0Fnl1l9l2VQ=; b=CtnqT8429EzNRyewP45Lg6alo6
	WFPwdTezd3nie+ZG8QUt5rQON4Wx/0INDoldpnhQnQYv4QoHja6k1oSNHz9sBUTEWd7i1ugvIDPIv
	efDtqwrpWxFiN6s4IJvlvvUxoXjqA2uqlHWe6krQ6yO9mQ8YF9K4UKmUq/3UmUdUBoW0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg58q-000000007pA-3DKk;
	Tue, 22 Dec 2026 19:03:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg58p-000000007ox-34uQ
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:03:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Jmq/TyPKkS9a46+kAeUuELE+Fm4oZdJNE+6xbg7DC3M=; b=GeC4aaQVZZiX76NR1xbqLPhlKh
 f32hlwsu+zAo6c9+pX1AqMEj22KqoIlYIuXzUOLE+GaHW5si0HTxYbNqLAN6OWIhKBDslOJrKV8tR
 tO5JtnVUTQBd88xAA6Qp5QGD3WXvqLRkdBUWAK2Ybx0aeR9QZFFiJHOIq0NXSum14UGU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Jmq/TyPKkS9a46+kAeUuELE+Fm4oZdJNE+6xbg7DC3M=; b=WCVN0rJ+UJJVDPQx1BneIw79Vc
 9IldXqcZHxtVeKvH46wFbWZn2YSPZ/YVR8bxSlDd5n6LDmtmooq/mkWnDdDxvRqk5MFX1k7BIXwz1
 ZMmAkZ0icje5ZalU+mSbvLxwqKvMimzAcU/R/FO0+DxJtjXjwAj5WeMNkrxdTcURBj2o=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg58p-000000003LP-0S80 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:03:19 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso682149f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 11:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797966192; x=1798570992; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Jmq/TyPKkS9a46+kAeUuELE+Fm4oZdJNE+6xbg7DC3M=;
 b=YvdS45+0gO6uv1EKydh/SlqILf7GEZnT9neFRFKKvAsVylRQUNBwrttko2BtNmeCVg
 YsD9Lp/3xaKRIfrMdSyQRwSp92SkdU97ELnWhUodHe653LahOPLaGaCobSoA/bCSF84q
 lvl3Z8OiRCsf9b1s6XuiJe8EP50KBFjVwWAsqzq4iRP8g/CuskV4oIdMqn9JaK3nyeEp
 YKntusA4sHADV+3GHpMGLFETz8nc6b59fV9cG7qixamTGKlSWSroKeeNUxSjOSmd7nf+
 XoPik1VHtHsd7MV7b3FvbpeOysUwFuqWC6yGaFKVHgs4UUoGLkpXEWWgQ1RQIOvYwLZk
 vNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797966192; x=1798570992;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Jmq/TyPKkS9a46+kAeUuELE+Fm4oZdJNE+6xbg7DC3M=;
 b=mx5SpzwAjA4NdO3ttHsO6rPls31KTABUW9cBBOZYibvprLfSF8Dso/npLJaiWzdk/L
 R370JEsxCPR/P/ZDaoTaCNDCDlBJVWJwwRJBoa8moK0/PQsLOKm3/ePcmvZxdPzP/No3
 kQ5O0uThaiDqaHaXPsa1OAZwDRv1Z7f06uNI3LVrzSiEC6rc/cysQzyICLkdwDCJ5S1+
 kOxSeVTpFP5kRARAd0d+iimMT1kY7cuu6mCMv2NbUe+IIz7MMs9V+QcBxx8S39+3N4cc
 Ma+pKNZKUtg2EIfy56unnFSSBd3KSLyF+LBtj03IKDFPYPFN+QNL3EwwZboMOEmh1Zb3
 9EXA==
X-Forwarded-Encrypted: i=1;
 AL+hErHfz8GkNce5ObG/rPl5eZMPRNuAcOrnGMKFn2PZsp2/vBdG8ydpqFXuzCivkrVuxaMk9keY0qMw5uTHqcAG@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGRSwIadZTqSlBsj7SFBkeaqeYaMhFwAb7GsRJlUik2Guww7XwI
 Uxakp/sXSQLUVIBPfLFVE4YkXOghQBdsR4uZb72SD2wrEwu+L+Hiv9Pi4x/uFMdHuGiloKFrxMc
 5n5MM+GqBJrnbI5Ydyy/wxX82v+GPy0pZQ5Yx1pFLtv2qytb1TeJs0O+HSYKx06hXMBSG
X-Gm-Gg: AZFdTZdosro5C3S0CGl6+eSQmm/HLrto1LtbCy/L5Bm9mrf7WDdFccNjpZRuUDexMyY
 oCNVFsTd9CM8xpeI/tmNOCs3B0o/39TqLfsG6DAWS2GTJJnVsvT12uVhDNNjRlDZZ1NiosbMcqA
 S26YUmkSvcaEOMwyJ2tb6rW44xT7z//+Nq2SrDag0oQOUBCUibrEdHQHIa/zk46i1N/SZ9btt0g
 Q3tNE9FZ+swVaA9MJNztPyxWVrB/soSOl4XsX8V4i2ns044YcR4ImqFI06dDFaoVm174jRP4Reu
 uamJmhlPmot4sZsG+RgpbVgggc++vhBN9glrJ+OLTghOHZ/gM1G3SxHZ6ka7x8rJ2ZNkUB2wcis
 LSLazlwThWwpJXVwIzHWO6HwWyRTWYJHWjurROTDCzXyuG2EsDp/36/2Vrym0B0JCPno/LQrkNR
 66AaF9q8wXVQw58osgqApWO7QidalgeTS95UpfvPkmJjgAL0JoGhjfsXHMWctroQbHwAg2qjD91
 Ct8/Fcjt607pOYEgyV0A3BN9/ajqSPca4+5BD6lYq+PIMKUPXqtTr0TIDMchoUlzCpYCfQ5oovN
 ec4CK0wQ4dvVo2yu+KAdvIAIxF+GAMfO7AGFrOhNd4S0OpxNXkSMU57G2S5/cTzif8hlXm7BbzA
 dqQjht2td6BgEHsjFnnoTtu2EQthzSBT9ac8H8oDrerl+Cy1/PKKpbU2YadNW4WgVR28WnW4G6w
 e+CnATPTf8lGSJAjN+D9KVzOf0w7grWHjBsQT1uw==
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id
 ffacd0b85a97d-4effbcca405mr5695386f8f.43.1797966192379; 
 Tue, 22 Dec 2026 11:03:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm26093865f8f.59.2026.12.22.11.03.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 11:03:12 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 19:03:10 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93
X-Gerrit-Change-Number: 2456
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2456?usp=email>
X-Gerrit-Commit: 4cbf8278c2b57ecdab91047b2f251ebe5559a2f6
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 19:03:10 +0000
In-Reply-To: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLklhNWM2NTZiOGE3ZGQxMDMyNTI0NzQwNjFiZTAyNDQ0ODNmYWQ4ZTkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6521cb71aa25bd18c610864f8ec00d2c553142ee-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg58p-000000003LP-0S80
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socks: Fix
 sign-conversion warning in recv_socks_reply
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
Content-Type: multipart/mixed; boundary="===============5585712757483295410=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5585712757483295410==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fV+bYZ9z8vA="; charset=UTF-8

--fV+bYZ9z8vA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail )

Change=
 subject: socks: Fix sign-conversion warning in recv_socks_reply
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia5c656b8a7d=
d103252474061be0244483fad8e93
Gerrit-Change-Number: 2456
Gerrit-PatchSet: 3=

Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Tue, 22 Dec 2026 19:03:10 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--fV+bYZ9z8vA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 3:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=
=3Demail">change 2456</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2456?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2456 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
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
lay:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 19:03:10 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--fV+bYZ9z8vA=--


--===============5585712757483295410==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5585712757483295410==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5585712757483295410==--

