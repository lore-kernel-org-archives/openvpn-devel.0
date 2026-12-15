Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720A1606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KjUFQL8+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=E3WHQ/93;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XkpODive;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=g7FhxiS+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tdYVM8/PrP7V96OAl/M0BTPUdMXBzUfmZOZB5/2c7Fs=; b=KjUFQL8+dFRyIOOgUwNBPdjdi4
	HsRM9VqIniG+WQz+K7wtQ6PqqVEGX1au0ZtUXXKmAaFrCWaWLX/BmAGcLVG1jEfsnxo2pK6H5WkSt
	Kjk9jyHpR3IrueU0mE4o6QXju/1i0jkfP3224slw5ClwY/3Cvwq7SthNZPinpPEZ18lo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZlJ-000000005qP-0zeI;
	Tue, 15 Dec 2026 21:08:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZlH-000000005qI-1g0x
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 21:08:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YMdHzP2KQ3oEgFuq1lK8laB+LaT70Dh+Qpj4ZVlyc3I=; b=E3WHQ/93lQeB7txe1D9d5LGsT6
 OuuW8q0cOsnHxmHehACIfq/J+tNH1onzuLzdI7C0tyMuNYjKpgz9USkKXGozs6TMTop5zC7+WphJ8
 5a/z5747bJU5tHzrgIUlhqjfDxPShw0q1Izj1/m6GDyNpiABlIXXnsR/daOKNplXPShI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YMdHzP2KQ3oEgFuq1lK8laB+LaT70Dh+Qpj4ZVlyc3I=; b=XkpODiveDJ2y59B4zfX5Hwz3Yu
 z4kZN/IfC8fVOnmH4KFcy3GSZ2izHGUx8VbDrLbZd8wG5rydwFufDiWV3OcN+mVPIzA/hIEwE/oky
 UdVl6JRsk4oTOMfGcAxmDtmfOR44oNi8kYEmGxFunmVtZeXotPMO5Exvsd7G+ELleAbU=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZlF-000000006Nf-3MOA for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 21:08:39 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so8642085e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 13:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797368911; x=1797973711; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YMdHzP2KQ3oEgFuq1lK8laB+LaT70Dh+Qpj4ZVlyc3I=;
 b=g7FhxiS+TLuUrO0fsb1W2QjV7RSngO4azywUsIxHCHB4bAsrb3WnyoBQPo4CS/aWEn
 7G2umeo0YkXOw0Civ18NkE/jJCQxtbHLrMfWHNfZ9KanFR06MZ0miKXVAczRwXUZK0y+
 RQSlNwZ0Qdg7HDRYwsfxaZkjgLDA6IEGop8P7MZviRLTSDPRaz0XKjjAdG9TZutn2nP4
 ISxDCGprSj3RqZNYA3CR8IiZPdbz/d18ixj3onmgH7t2KFAfAOJP2LoGkxCcbqVUqcgr
 k8/qnJ1YKVlCql3Surwel2ClJmMHyLBzV4Qpt6ZJ1WVC2EMGD8HhMK6KDDFHLh1pD19v
 R+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368911; x=1797973711;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YMdHzP2KQ3oEgFuq1lK8laB+LaT70Dh+Qpj4ZVlyc3I=;
 b=R3Ox3lyzPYzNTfVEcku2rOtLK02aTcRqsEAdKi5himWNp6g2BI8ue/85tGgKR9uk6Z
 qadbYMIF2bPA5kVUkarrAHnMxiCfsrGkm79cMqBxaGuqNGjBjrluLTIKPEw9ZPU8n+iq
 5B+mVmG/LFAoCVRRq4bKcqws/61HxC+o2MObsSAZiFo8gGxQztnnZ7zgrXImfixltXWg
 RJD8gMVbj7ZQoQuoGzqIrklKp3vLOYL0eX2/krMPSk5MQo/VjwJBISdWwjNCV48IjMe8
 bus4Id25hH0rOFIy6uKT7tJWXVLJEaj4yFNwk6fHHEU4sMXk6meZiCxoRqjGueAdOTkm
 2Bmw==
X-Forwarded-Encrypted: i=1;
 AL+hErFoZf1+DDKj6RHo+4eHOAjviq5+t3fLewRiY+qJz3iT1rG/UP+UFWJR2VNROAzjFXM9/Emm0bNxfVUOzPVj@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF++5AqVNlSQvvNQ+3+aTM8DZjmqANgIkf3pa0F+BEuu+vzKCLd
 6ru6EdJZHiRhuSRmFUQtKK04i+nC33lVmabO3QIKcyMUpq8oa9Nc8ZBT5XPDcGmnaO4JNFHldHK
 b+kcH6rR7OHAOH3OWDGBztT6sz7L2JZaerTkUwImOKanT2Fq5lyvKOnwL0amnY28VpPo4BnoGhj
 NftCuPIQ==
X-Gm-Gg: AZFdTZckoRKRBvjiupBOfeKYI7FJt4Mmb0LfPk3VgFoZqgE/ZKcUNSfsd0rU8y/0KuI
 h5h/vPWONKAFr1Uxww0M7yG3bVAZwvs8WpY2gVSJFvjsCzeGcCwn5mWyDYsXoFyCvddujVqyqXZ
 EPhQmD6LV/I2K4ED0JI5AS8uqlSTNc2YEwr14GPzYUH9MsBj5AVHCrzoJjW0KRVQIB8k0s138ck
 Jpxt9QphZMajD9V077OviPyOwgCTbQFZqPz6N94hOiZuvhZEU+yBXoliCvbIePRzv10DosxWwYX
 YRZlOYeTKmLPU6wc2MqaLnL+HM/PqDChrmhOkWu00a/unnoQCdGn9MSy4ACIBaxlIuiEtOsTSfS
 JZTmdoEjOWnAeyEDg1gr/Kka687fcwvmLroZQf7M42chiCgHRb0f15SnO/SD2kgc02Ck5sPoZIg
 /7YRVTTriTQe97YxHUdf6y+dfS5kJ8pOIXDOC/srKcohQzQ3NT+6m4tKDNtCUu0e1X6UnrxrjRD
 ySQc3QbMTz2lGlBIdkJpV0zFHnH/9atuIk7twUR+pgmprmqzgeotRxc4Wykc2jDjAtVZ4PLnRW9
 /INzketTqeNz0C3n7SHdodjLQaqGOWEDatRt89iZuWD4y6CvBwlmdkgoo3o+zZaYT5YW0/5XPm3
 en71gSLk1UY8+T/dDhHDIdWo82aMaXD0SwRzuHkDxMhr/xWfsXwCqPgvDd3//9f3YNjYqEfgQWQ
 9xN6vx2CoT3fUQvaxrZwJOK8E5xzAftUKOXguZYg==
X-Received: by 2002:a05:600c:34cd:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bd936c6c12mr3680975e9.13.1797368910823; 
 Tue, 15 Dec 2026 13:08:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8c775a68sm81170155e9.9.2026.12.15.13.08.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:08:30 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 21:08:29 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3
X-Gerrit-Change-Number: 2438
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2438?usp=email>
X-Gerrit-Commit: 4d6072eaeaab6d0679ced5a05d6d999fcdeff8e5
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 21:08:29 +0000
In-Reply-To: <gerrit.1797367863000.I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3@gerrit.openvpn.net>
References: <gerrit.1797367863000.I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzY3ODYzMDAwLkkxNjZmN2E5N2YyMWI3ZTYyNjU5NTdjZTAzYmZjNzhiNmZhNGU1MWUzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <09a154931fc3b53ed86a18dff16bc885a9e54a62-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZlF-000000006Nf-3MOA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: remove
 every pulled dhcp-option from the script env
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
Content-Type: multipart/mixed; boundary="===============2424772450531724996=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2424772450531724996==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="omSd6sTvpN8="; charset=UTF-8

--omSd6sTvpN8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2438?usp=3Demail )

Change=
 subject: options: remove every pulled dhcp-option from the script env
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2438?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I166f7=
a97f21b7e6265957ce03bfc78b6fa4e51e3
Gerrit-Change-Number: 2438
Gerrit-Patch=
Set: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit-Comment-Date: Tue, 15 Dec 2026 21:08:29 +0000
Gerrit-HasComments: No=

Gerrit-Has-Labels: Yes

--omSd6sTvpN8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2438?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2438?usp=
=3Demail">change 2438</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2438?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2438 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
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
lay:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 21:08:29 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--omSd6sTvpN8=--


--===============2424772450531724996==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2424772450531724996==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2424772450531724996==--

