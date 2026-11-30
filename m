Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCC6606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lRSYAxQu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RmZzwt8o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VQnC0Iqw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JAXapzqr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+ZsM8bKVfX1NQvnsGXxnMhcOfNxsMNaRfal+6LpfTmA=; b=lRSYAxQuFwgzhXCGJKDszYRQd7
	4l8Ju4AUo4k9+79wbrmzwKOUOdyEhmOXpk9e414sPMQHXPp87ZZRsab6n2jYrp/lB+vaq1+woDIlv
	FXj7afdpZR2Hp2vYkyRURZvZF6xc3hn81q21RbIg0/LSwgF8ci8Uq1vql1/98dht3HII=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1b4-000000005nn-3VG4;
	Mon, 30 Nov 2026 13:39:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1b4-000000005nf-0Z5U
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:39:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dMKJmSNIg29Cxr3DUFPDQXM/eIiAmYZ3DLFUmv9ajZc=; b=RmZzwt8oAr+sjYwbq6NLOAWBnj
 bHSlVtP92XxcodfYLmiVZLcIK/3CmMyd82TBeyRHLnQIm2T6lNEBnq9oCZc8pgKJbH19EIFt3/1Lh
 m1biSMBQQLTLS5Kmr/i0+dQyiMCvCgnZn++2aAROMqDJcijJnskqYVPgnjiPjcu+beBQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dMKJmSNIg29Cxr3DUFPDQXM/eIiAmYZ3DLFUmv9ajZc=; b=VQnC0IqwMX4X6VkU9AxT0PoUEp
 xlW9w67NlAy6XjaJW7AD3oECzL6S/hg9xnWDgPvVzN6qlkbVlziaD9FgO+no2qDXO6+JxYCFnLvpj
 S2tR8XpDrxTyZlp5ujdkXExoyEEhilUZ7KykPlJbfB50RFJGpeabuvFas67W3EDI6A08=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1b2-000000004NW-3TwU for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:39:10 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so8147214f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796045942; x=1796650742; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dMKJmSNIg29Cxr3DUFPDQXM/eIiAmYZ3DLFUmv9ajZc=;
 b=JAXapzqrZF62L4+3E8z3ay067L8fYIn54Hb4CX4M5eodXL9PsNtBVCpuKyXjiozxv+
 DYkIjhugBof4cmoTGPkgPDg0eIu0XjJ0pwyAllxXmprqQyamhnm8fXb9qL8pVtbVRyr3
 /H5AiHoGcCeZcUW6IGgqWd7sT9MFhcM8Us5KSR8NCIwu+rLVIye/Go6uTvAqTdegl4+p
 N9TaEx77xQn8pPhVmHxhaXlP6gtBnR0fMtJvwZq653yT5HqMo/aFd4UOwghW7+VuYcjT
 OzrZpxQotp5rhNZRwi7uA3g1S+H68w6IWr2S1ifmXvIkWc84K7P7GW7q1exX9UqCHFip
 wRnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045942; x=1796650742;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dMKJmSNIg29Cxr3DUFPDQXM/eIiAmYZ3DLFUmv9ajZc=;
 b=tqqpXlR3ZJhIEYv9b+0DFIv/ZOf8uuk9M08JrPif6bebZbZByZdzzxo8pvMmehRamF
 syBk1nSTOaDlCocSULdMRleDJ25g2YRrwpBkIHhCrEPnOoLvWGN2k+BekNfvnFQVrbmA
 yuuL4bEMHnooHMHR+D8EZp06V8HJy5/G/OFx1qelgypZeuAXRja84ITK34MiwzdytRKK
 IOE86lW2d8ftdRrAw2kR+/GxcYLZWQW3kmy0fyBiqhG3arcKDRiPz6z+lJKVh0qpu6Cs
 fvzCk8gCMytiXYhNIGa4ADo83dj4McrV3Z//7A/2Ci9MQ1N1U0G2YuCkvbKfQSX4SdwE
 rxWw==
X-Forwarded-Encrypted: i=1;
 AL+hErFq5/kTnmGk+tE4YeCxQcXMegWllPUC7OH72wIU1XX9LEreLwiFg0hVHlDV7WmSuY7tMBfztuN+Ue3bA2R6@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8RZWIxGKTvjNtTCy/NB3YMu+uZlrbNO0UY+5QtjofQ4eBYtkCy
 9sca/h/eiErbWcYKM86Cqn34WJB4rkg/maMIWb09SX7b6WjZLpNZqJn/C6x2yhm7RxQdTANuVXM
 fMpd43mLoEmXBTC7/jHqtwFNznVLHn89S2f2pF+YegmwTrZumOTvPYriUVIue0Nkase0U
X-Gm-Gg: AZFdTZfofQOgY9YFIfYrXDg8Jr/CnpfPYYOSopP5qVcD2OcwNGfP6JsrGDxhIDgo5qG
 14+bgpIxYu7gde5ta/7Bg7IFFEXV+ccX6CIL2Hp984yuEuzLuI7mZxfNGpo/t313SZMTNUkl1jU
 Ob92SBQOjpSHEtEqcShR57RasT3J3hKOZjv02nzq3+ttDdWTeirhmmKcktLOhjpLmqDMfzJ2eM8
 UllFClnoeAz/poKugO9tJEjpxpqmTO+aa807/Jlp/bz6dprQbLvDMxIEOgpG8yG9LlthQUaZUna
 8rNEhsMeVfYFHyVfjH4W4NDW6vUy6zdmncqWop/k69oAEpy6QPll6EHkhxooKXQ9h05fSJR9rJh
 hyfkHUO3jnZWR6SAEzm/hlhP4WIrs1K5HWbBXTrCVJmhj+Cd7UCQf5V+V1BgirG5eem4QP4HtOL
 B4vIGqLuQw1xfrSP8FqoG/Gd35uDeeBW90Ej+ydPTAy0s62a8jCNG3UgNApH1S3RPUYTKj07yha
 P2kkLRQ0C2IiiEkWGvi7mzxuEYZsjg+iww1NpMGlrFimGWlsgnm22ZNEejXMuRmOHU+aZQi0wvN
 AIxkDACG/p9fMXgNCbeJOto+xY6G+yrCPDIcqgHFji434XMMGb4pB2oW8ldL0niXJMN8B+FpKZf
 qpL8Kqhpd2C1k8IxzZS/a4Gyzb3LST5HIRFQ85GrDI0n5vriUgNpPKfo8EDExxsfjU63CRPvb0H
 sV+VTq9Tcv6Gqtxog=
X-Received: by 2002:a05:6000:4b08:b0:48e:88e2:fe6a with SMTP id
 ffacd0b85a97d-4abb514640fmr68407262f8f.49.1796045941557; 
 Mon, 30 Nov 2026 05:39:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b33a596f9csm35519672f8f.12.2026.11.30.05.39.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:39:01 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:39:00 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
X-Gerrit-Change-Number: 2370
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2370?usp=email>
X-Gerrit-Commit: 5c9c50999910bc2ab0dbbeb60868b6df3edc8178
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:39:00 +0000
In-Reply-To: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
References: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc2NDkzMDAwLkk3ZTg1NDQyYzZkNzMwOWI5MGUxOGEwY2VkN2FlNzA5YjI2YzZkZmM3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ff24cf4cdfb102290021c9199b91b7b3f1d36830-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1b2-000000004NW-3TwU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: use
 delete_device() to remove a half-created adapter
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7617955679261666226=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7617955679261666226==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kARMwrHCbMU="; charset=UTF-8

--kARMwrHCbMU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370?usp=3Demail )

Cha=
nge subject: tapctl: use delete_device() to remove a half-created adapter
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:=
 Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2370?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I7e=
85442c6d7309b90e18a0ced7ae709b26c6dfc7
Gerrit-Change-Number: 2370
Gerrit-Pa=
tchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Comment-Date: Mon, 30 Nov 2026 13:39:00 +0000
Gerrit-HasComments=
: No
Gerrit-Has-Labels: Yes

--kARMwrHCbMU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370?=
usp=3Demail">change 2370</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2370?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2370 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:39:00 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--kARMwrHCbMU=--


--===============7617955679261666226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7617955679261666226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7617955679261666226==--

