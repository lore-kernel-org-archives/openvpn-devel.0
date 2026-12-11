Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B845606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dVGgLbaV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d5nXEbJw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H8KSei/G;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gnanlV1q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E2Mm3U7Z2Jxa0CxAzwvo6mv//gRvUSPlu5Xp2ADCXKc=; b=dVGgLbaVB4DNB5EQeC5MeaBu3a
	j2S+ZAg9Nml9eKYXRHnX2x2h1z82HRn8bJFXx1VwkY0in/NUJCMu/6QY3FV7M0zLG+Lv4zT4UxPwN
	YeFL/VJEJaaUlHFi5YKVNRA96JA7N19OBhfCdVtM1RtOwcicGRj1QWEEGHLyvaIzXjko=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcAUQ-000000007AC-35kG;
	Fri, 11 Dec 2026 23:57:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcAUP-000000007A5-0GV3
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:57:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/Uu6ohUfS9Fn0ZGZVDjDb9sCp48nf3XUf+W6AtD+ZCM=; b=d5nXEbJwQAnLQmGWeWQ0CYF3Kx
 SbDUJnCrj3SIOps96wXTiY2uHcVCyi6++/Ship8yIZqPkGSAL82mqZQp9pCOmFIzi84DeFKfJy68z
 Q8zj0CNlSIAgaQIV55VUMm+GcTbsK+hYoIBz4ICitZq+0yXkvSAuvPD+GTcJxsP9t1W8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/Uu6ohUfS9Fn0ZGZVDjDb9sCp48nf3XUf+W6AtD+ZCM=; b=H8KSei/G2jTRDUOH+3lf5xIOCq
 Ic17Xf/VvBKVc7iLNVdS9lNO0KuCyVUsJAH7GGTMopC1QJZafOTSNkp7KbBYOR9hCXPzlcRW3w9C+
 rOW1GXINvzEwrL/uxsxd+1lLXIRcR8ghI4KMO7IjZCAYeg/gOR2eIULIv5PuY7IUDhk0=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcATu-000000000gg-3zLh for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:57:24 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc2e1bbb7dso8917125e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 15:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797033408; x=1797638208; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/Uu6ohUfS9Fn0ZGZVDjDb9sCp48nf3XUf+W6AtD+ZCM=;
 b=gnanlV1qiQ66dRzVvxet9jQqSMd++Rqpi4N0SJVWVh6HdnVZi0tejeo1iO6NpORVMY
 uFAgnHMdpgfU+DuASPYyE7cJGaaYehRbJRWvOeG4eQ99UGaPyqiKAzKms7VqEBPrlQ4y
 Csqiif59VvsiC3aRk6wBYWQ/5Ygsv+x4SKZykG1XkJCnR2B7EE9bx56X6C/TqAwf1sRh
 S2HQ3wG1hvU1KE+VpKnUOD9pDJqjSm6ADi40PqUgbx4ojwRJwjLtVdeMI9GnTtdr1YM0
 d/kYn9QdVcIyBerK6QAqD+zK0V+YDPCd/xA1b82v+MOW+znHtHPwzeNPGC+Bd4hbAarB
 G16w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797033408; x=1797638208;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/Uu6ohUfS9Fn0ZGZVDjDb9sCp48nf3XUf+W6AtD+ZCM=;
 b=ODaBl7yleNIysSyFPNAx9WO/CKLdr55c54+TBMIQRskBSJJ1hugIDkCT4muY2hopIU
 7nibEDpprr7qWRQZoubZnEtrMDK1WjlKiHKBu+Uj7SwOycrg4MSr6QWezFI2DwFu4B0J
 pKwDfpsD+56pvLlhxQGDiVc+0siIm4RGmKuXDeI2N99F48znPUOYMFhnusv+YXEn10IA
 Cv9z/vlf6fZzScF5JffKko4YQ3lErmut7XOd0KPdVTMhULH9Fgtzp0KuEWBVgXnt55pS
 sdoC4NN77LbO1cM24Wxo/qC62lIR6YCAmHBFA8dEXPDMR2BEum5bncic1bWztZp5KgZr
 JKFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGCjNDDQVnj/l1biBloj+BYFn0HbsTYSnx7SajJaSG/ZqUAxA1cxpwFaLIcBQ7fi2ODgfQ3EToorKK1ds6l@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8pQfiJtlDZKCWND2oASS2Thm0JiBH2hu+dxajVOKlQqzuhml69
 qRVZ+iTxwir7vWxUc1ic8XSy7wLfY76MThHv5tTeJojFCHuK9io5lxG2NDzw/59oLj+1GyT2R5d
 X8Q3jzC61DYwkBosGtlEqOatHscgrDtelsktT2BRlrl/x86wqOZHjDSLZuBrsjBj6huRPGQdWYq
 U/shqeHg==
X-Gm-Gg: AZFdTZc2hvT9EE2OJ1V0iH/Et/zESwYCiV4RYW4ZK9pPbZX7kiaORvxP1L78zoMfVXX
 J+kQtyKXagwEyJU8oXpXmle5upms83KPdWj66zMXhsctRh8uquvRBhAMj6SKodhxhG8fmOXieGd
 6n37TupIEAgBEHfa36Gns6O1//3EoQ7yDRCevrXXYhM/gkcqOoLAoOlsyoZTiA3DEraiACMdEON
 qoqSXx6sZtHCDor2Vyyo+fVzr4zHzZt/b14SGGYL7xzxh7J3Dyk3dGAwKX8kp5q829msaBys3ub
 iA01U9qCNteUC9DCNaWnTP5lvMnj5OJq0tY/2QqcHmLdb0VBGR+2Z+rMRO+VBWzy4cdtumBM9II
 E+uqUkS7f9JK8lWKH7przOx4vhDvebXFVH5epOQLe9Pzvje4eAUtMT2m2d/3j52c4WvkTLiP0Cu
 Ao0IJMRh2VpqoRrZ/j7ejSzc3GP4lk3Dv6o5WYF59CKhBB5Q1Im09X50FDW5j0awrcziLmXgjfz
 vlUlduv6IN0o+Iq31Ji/jmPbpfKKY1NZGXg04JAszzzZsg93xkYbhHeF4y8LpJPIncvaxzO67Zu
 4Vgl5m8bftAsHyw4HdrUIksz5rRj7THSBPEpD+yD7LHFBUhMc6fK43uksJnSJfOLkmOUbyHcclt
 URiUMEnihZVIwfKdF4cS08nMveRaks/3scZiZZ2v8DIDzzrR3QEeakn4FHoNZs5vo5S2uG/MOCV
 iKtUwELnjZTj1VHczZbPsoJ0ksPIVtft6aZjsg2C0wElZgDVD5sz9sR2QQ2Zo=
X-Received: by 2002:a05:600d:15:b0:4bb:d8f0:20a4 with SMTP id
 5b1f17b1804b1-4bc27a30da0mr83431445e9.26.1797033013136; 
 Fri, 11 Dec 2026 15:50:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7af27sm7507333f8f.26.2026.12.11.15.50.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:50:12 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 23:50:11 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
X-Gerrit-Change-Number: 2423
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2423?usp=email>
X-Gerrit-Commit: 6a5660388a202983a7ca15de4657a4c866c992bc
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 23:50:11 +0000
In-Reply-To: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
References: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkllZjQ5MTAzZGFmMjc5ZjgxODEyYmU3Y2JiOWVmMWY4OGRiODQ1N2QyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f1617a1bc2f24fd6d9c461b8580aeb4e6d3aea97-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Headers-End: 1xcATu-000000000gg-3zLh
Subject: [Openvpn-devel] [M] Change in openvpn[master]: plugin: Document
 actual syntax for --plugin and cleanup related code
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4625715093743537903=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4625715093743537903==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="iXHV9I56Ofs="; charset=UTF-8

--iXHV9I56Ofs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Frank Lichtenheld ha=
s posted comments on this change by Frank Lichtenheld=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail )

Change subject: plugin: Do=
cument actual syntax for --plugin and cleanup related code
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

This change i=
s ready for review=2E


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2423?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
Gerrit-Change-Number: 2423
Ge=
rrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 11 Dec 2026 2=
3:50:11 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--iXHV9I56Ofs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld has posted =
comments on this change by Frank Lichtenheld=2E</p><p><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail">View Change</a></p><ul s=
tyle=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail">change 2423</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ief491=
03daf279f81812be7cbb9ef1f88db8457d2 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2423 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Comment-Date: Fri, 11 Dec 2026 23:50:11 +0000 </div>
<div style=3D=
"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: No </div>

</body></html>
--iXHV9I56Ofs=--


--===============4625715093743537903==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4625715093743537903==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4625715093743537903==--

