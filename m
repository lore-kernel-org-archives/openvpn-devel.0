Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AA7606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GWFteWYk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eDmKRYpR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PSzB0uOK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b0Ec3yn6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/a4Kw9LZzB+LtHS9mFwzeMO84V+qcjvajZKZZ2U12zc=; b=GWFteWYkEdRWFwXDl1TY5YHcB9
	ofQ/qXX+v/sxGYbjBdX+gFtE8/X2qh98OeXuKO6UA4vJIwgiGBLsTyVx41FqVbFXIm1OVwz/9TRW2
	7G/7nCm/yCjIBgSq3OQ0uMRM5l6WWmy3NerKwp9BA44paclhgMrZeQlp6XS0dzulIy2M=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZSt6-000000007xJ-23iS;
	Fri, 04 Dec 2026 12:59:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZSt5-000000007xC-3Lak
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:59:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dn9oaVnXB4dJbTEpytjmPgjNFkMTlhWJAnvTFyDkrW8=; b=eDmKRYpRBYAKPAB1/7Lv4JUMZv
 RnXWLVv/j+VK7OKJLxe3FYSELdt0H82DmVFhMrn9cIwdjuAqGXLEkKWMVRvu9R585qhabZWtTZjEp
 8dL+5kg+0qCAnvA4Lv1u6F867CRJVrlszvWWfVVFIXxeAe6D0Ri3T8jWjkoaUcHlWNDA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dn9oaVnXB4dJbTEpytjmPgjNFkMTlhWJAnvTFyDkrW8=; b=PSzB0uOK4L2NOVoiC4vz8tfb5U
 pI5j1wIqchvQ9dnB7+yiWy0MzVmVatSykgjsHFL2B44q8gxV6Fbm3pxE67QkVD13LIr1mPfhZ32S1
 BnaVNVUJwj1dkmnp1pjFSKFUCqD83ysnC0+L8xGthLSkED7k0P7kT19SzFoLwjO0EZy8=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZSt4-000000000Lt-1ZG4 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:59:43 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so569186f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 04:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796389176; x=1796993976; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Dn9oaVnXB4dJbTEpytjmPgjNFkMTlhWJAnvTFyDkrW8=;
 b=b0Ec3yn6SdP7hB0D/ntF48Ywxos1XIAg6XOlYftsl2LdaEzRuvqgfhL5YoEZweqjut
 F31f91nlwEzaxnHSVP+ltlYwaLTf7acmHkTs2S3z0HPPKl1WLTxqYBQuHxZ+hVm3DZth
 9WC+1DuwjG2NXEeBg3xX77X+uU/qvj1e+0E6+1DYpOYT47KlZ6iDbeC2+ONupeSyk5JD
 SZEAC9t4U4vwqqHXFu3OEpUNq3OmnvFMI4E6+mvhyZrRnyCC6+mMbo0LciWiBtE/WyjV
 eqZve9W/ns1ya9tdH4FuX/q8CPprhDmO/yc6nFkC4YOur79hcPghgMW7c+IFLpMTodWG
 SdFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389176; x=1796993976;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Dn9oaVnXB4dJbTEpytjmPgjNFkMTlhWJAnvTFyDkrW8=;
 b=JU2G5vN3BO+qDzYh921MhVuSQaN19TUYXUwsW03leRPzJjnLmqCr+kTjtjpGy87OIl
 RGp/ep3o8EN9Z+INZ54CxR0IF3aBCVKNQnvhKe35+6mIvdsYAysVrEasvoY1//Wq+4Su
 3vWjHOpVuLtxy7AgxhX76Tq7N2Guoz0j2bg3mLKki5X1FeX1ebRhGxWhF4cbati78tp1
 kHB3+v41ROiBlPejDkHZqBxK29B4+EfzoIJLzQau+MpIf4fRxQqYnLRHOPW79C5PHuIz
 RxuMNzqS4KlJjJ42QSAwU9qqKHVwWOGrO+i8Vr9KuV5/ypazKgzdyonP45qJX1tENNoT
 pkZw==
X-Forwarded-Encrypted: i=1;
 AL+hErH8PaV14fqzDVL4LxSxo+2+fui+RpAsrGk7p2YiSXASAyr/ZKysCxFAL+KIWnA+qB/I5q48IiYdb/cS5pv6@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGlQbokBMM9AONfGtDB6PNQlN/zxj2cthujUBL0TG1mQZwPzWgP
 ydHqkALJxOgUaMFJScJOKSU5UwSrHeNCvPUjx4KG52jYCptp28iO5MCw+YKpYHNhzlrx/fsn1xX
 yOsi5SlElbOWYcH/PmVmMXowcdhdKG2vH6ZJJqj5rmhjMeggu+3gkRg7bQcgX9YEgHE5p0goSNP
 uhh89a2A==
X-Gm-Gg: AZFdTZevhj1k/L/H85ldiXPQxYH3mq4RgYQg/HZKvD9xdbxqsUlBv/xsaQL7bqqZaHs
 m/yKQaXgcE+L1ZpZC6WyeN4+NW1eMX0/PtGhwXFW//RojDMRogNG8sLEMVoPuA/73Y3Fwc4dp2d
 DJEJR+i+bMEg3Pwu4gBBrJZO7x6Vyqqef/EuFjJEr2NG5cqOqQCBYk38ktQTzpovnKq91Er/yHb
 hiw/chGn3klKTOmx9Hr23r5gv9BQgJwh3uaipHELh0tR575Lgg614awJ0ZBLRAYl+BzG/mGnFv8
 HaJfggV5T7bNLUImaay29fW+CfDkQPsySbEjrRJ2uwJYQcr8xgZNBrD/PiiaEvEmPX/2zcDZv/6
 QIDRYwlQ0PrseBKjUaL1LCWKyKhBgOEsFPeN8CIGRtHyGrNYHFCEWwOjiBMV0yAnZhcqAjkCH0/
 uJx4TLK4u5LhAkSs8cGvSagTqptqgnNbn1kys9LJa9qSYhhjGyAMjPw+1el/ECxA5tqLNASvf0d
 bS27/4DgOvj8Xtbyne1MgzoXR8WIa4x9q6ECIyAe8ifxCxfyAO/2kpIwCGYPwCDPKDz1sQf1Qm2
 KgFaht/qrIf7cQCWnKJdk/RW0mb7m/N41IMV89w40w1gZp6uCegT9GnIdu8iM2exhzRQU/K6i8z
 hNy9OCnFd+WEjNnxaX6HYnxXQ/IyG7J2YQ6707JskOkeip7WO1BPo1Eixud4wuCunrMSgQlUh/7
 gesNErQUz0VQuYWw==
X-Received: by 2002:adf:e88a:0:b0:491:f150:caa7 with SMTP id
 ffacd0b85a97d-4d1ecfcc9e9mr3157599f8f.54.1796389175627; 
 Fri, 04 Dec 2026 04:59:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2f5494205sm1575489f8f.6.2026.12.04.04.59.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 04:59:35 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 12:59:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 3335c4043ec484bfb80908799045afde7b3bc80d
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 12:59:33 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <29daa4c8fbae0862a5c71bde7a8e8dcfcfe8e06b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZSt4-000000000Lt-1ZG4
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1914358193690641445=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1914358193690641445==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VyoOl+C+dlM="; charset=UTF-8

--VyoOl+C+dlM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Aravind O R has post=
ed comments on this change by Aravind O R=2E ( https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2213?usp=3Demail )

Change subject: configure: add compiler =
and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Patch Set 5:

Patch set 5 only rewords the comment above ACL=
_CHECK_ADD_HARDENING_FLAG, so it says what ac_c_werror_flag is for=2E The g=
enerated configure differs from patch set 4 only in those comment lines, an=
d my 19 configure test cases give the same results=2E


-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerr=
it-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29=
e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 5
Gerrit-Owner: Aravind O R =
<aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 04 =
Dec 2026 12:59:33 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--VyoOl+C+dlM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Aravind O R has posted commen=
ts on this change by Aravind O R=2E</p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">Patch set 5 only rewords the commen=
t above ACL_CHECK_ADD_HARDENING_FLAG, so it says what ac_c_werror_flag is f=
or=2E The generated configure differs from patch set 4 only in those commen=
t lines, and my 19 configure test cases give the same results=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Ch=
ange</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"=
>change 2213</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/22=
13?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div s=
tyle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display=
:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"display:none"> =
Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravin=
d O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 2026 =
12:59:33 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No <=
/div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></h=
tml>
--VyoOl+C+dlM=--


--===============1914358193690641445==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1914358193690641445==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1914358193690641445==--

