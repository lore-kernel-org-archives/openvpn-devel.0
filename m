Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410F7606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HQX5xX3P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hqVN9H7A;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TI9l1u99;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=M2Cee0sF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r6XxqEskemGHncuuDVLvx/Cs+IsKcsQLHP55PhcQK14=; b=HQX5xX3Pz6L61Zmcq3yLOPOIFh
	98JiZsBxF1FDta0KINWVQLn8QobBnZJ5NOFt2nN7E7bTzpVl4XgEZeDW/cOGpQqWmk6T0HTmEM97g
	8NhXiiSVvT4u3Sq0brFp6Cgew1nd4AH+e0r1Rf0q/kmVoQ7ZHpdbbJ/blqM89RqmqVA8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfxsX-000000007Cz-3HIF;
	Tue, 22 Dec 2026 11:18:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfxsW-000000007Cm-2oXt
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:18:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y39BUBC7kcC04GuF1SDxBa1ERELyUybVF4b0fDezP14=; b=hqVN9H7AwRDnP95SuzpeN8po9v
 TUMGcqnBuVuFsY+WlYXXk0eucG9Op11SMOfUDwW15Wgfo+Op5cYRlI8O7SkYjJUn0xmw3oKEzZb0F
 FDCdDa4pcyR+n8jR5NICJcrHi1WBlS2h3UknzWG3KkGB3XUWptC7vvvCwT2pX/HpmAgQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y39BUBC7kcC04GuF1SDxBa1ERELyUybVF4b0fDezP14=; b=TI9l1u99c/Au+MgffNUtobUD+8
 ZXTYrpVf0V775letytkUK2Cb2Gz/PnrYOa0iN9R31i3+dG6SpzE9fGMcvWvgOU2zPTbQuAo722PQK
 UvZwBLgep3sxwIkg6VpwHC4lwFEfqMhvot215rfcmnSXrR06OM+6iZvXrqkxn2RfOJR4=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfxsS-000000007Wz-3CZN for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:18:00 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso490393f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 03:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797938270; x=1798543070; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=y39BUBC7kcC04GuF1SDxBa1ERELyUybVF4b0fDezP14=;
 b=M2Cee0sFOt/lD/0AljbE79VBeJaxp47Hex/xoCNUioUP4wmKUaEXiUVBsLh6UQm9vc
 Ua13d4ZI+kAIeaNvcUrB1KYJtfNs1Xf/hvzGJXQeRk/xj9l/KvwYtFC9S/4dfuRIgRBa
 lEboNxfTDn64Ayog4DMV787BneLwhOsgY0ro/TI1BUrSvuiO+m2kLs5NGvPr88SKbSAk
 HN2pmIHygpQZpvalDGz+taYUokgZlpiBnKcLyh+/QgLgP/C/aOEm6/vlWlSl9bd6hkpx
 1P3K6cN/Tuz5vEhCOkqHFZPpl4GFbSuRbS/LOWDnIWDqGiYQpdTodDplJhJlDOSW9ps5
 iG6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797938270; x=1798543070;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=y39BUBC7kcC04GuF1SDxBa1ERELyUybVF4b0fDezP14=;
 b=aHA4wnYzKGzY6AzXHamAtyGX4bPXHDqWq+TWiPYP5VcUaopTI65DFGQLhVzAtu490v
 QGA1Eeb+gvauwL2XsQNi90ncT5Tv0Ar3yHpnUSwQksdxJ7OpEtQ4YUgATZJqXdcemQtC
 gj3GYx9QzQ42GbHk7s2/bJ+ABtxJBHIlOF3DdOCtECZRzs056XRbLJaPu1f3769Go06U
 sWQlA0dQzQHIWjgaGJumn60KqLGINRwv/U+qjjJXANyQ6k0/WYaKupdWa192Dpl6yYqa
 nu/EkyIpSHt80JRwujN7cAxlMSKT1gW8P31XjlAkDay0WBYszcItDKeFh6iA34XQK2O7
 OGiw==
X-Forwarded-Encrypted: i=1;
 AL+hErFrzqeP50UfLS2eH9g8EtRqt82v4cjvx+gPbGBlP+fQ+/ihtdupQ+s/W6CyKlp6MyL8aeEklgPTTG22JP83@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF4wicKqFWml9L6z7eGOOtgLK2/VA4K1+Q8zVT05KeTCmTbeiQV
 IOWMSpkYknDAD3zbDn8UlD7SmySJyBUyMkhZzDcIiA1oUxzkyEoNOy/HoJ6Vw9kJ5qBeE8zktfy
 j0+QiUbuxkKtrbFiNPwcs8LkisJ2MyOqX6/UmEJg2yEyIvRvRez2alZkyxhKwxmRJTviW
X-Gm-Gg: AZFdTZfCtjjSjEMgOmHgju1I0ac1QnVIivFPb33TAq2U6iignAtkNZd2pti63czepP5
 IM3EVYhrKctZOUBjl/Ywjb41i6yaCwY2TKbhpRpHC4MCIeLkvai6WgZhU9I5Hs6mMXlvkmD9en3
 o6PDTzzbTyp4uFxHXF7FRYP8kdXKEgvPxFMyEsR++Wv9g05mDDH8njbf5M/WkeuA0f7jQpTZjc+
 sfEempI4FS71csVGzVGkZbbGnW5L9UJBl/HuDCqDTgaPyDQRxYB9JrfcKvvxx7F0BXDh12I8K+W
 oV2HUSZa1o8LJD8nOPjM1/+mtfM1o1YGk0rWtTrGw0rkIipWbqgYxAhYpA3xMBonFk+6X7+dqqW
 v4IfNZGanGtuqG4foxOGo+hvoVUHhNxnlMXbFrJKoZL7Qw24GYXAtcNnh0OT9xx7spQBqO217vi
 EJw8K3O2ZSyPkoykAZzaU8WAJoAJkXnONjVKRUrWRZ/MSFKLEYDkT+2K94Ch/s6ZN0H/VsQ7wtI
 BbFh81Ba2yUyV7CxMAEdpyOiohiLA9++RAEp6PjjUIbO+bDf6tF3rEJOKXhItrS2/jEOxFkLacT
 zEmZkw1iLoZCoaRjlYR4wCFeZz7J80ZclKqZgpvezk4oUj6cWhd9UCP53qxwaRJWKpbeyxMdl0y
 2XKuFrXx3CfvteTmG5+OcsVoR4SGjKjgwuwbSegqJ0nXme6LASxSBv0rQqoOvhQQ24f/4uikqMG
 fq6XcUl0af9BvA6S/jB/m1y4c/mqd6W7UIvRHZsg==
X-Received: by 2002:a05:600c:4692:b0:4bc:316f:8cac with SMTP id
 5b1f17b1804b1-4bdcf8bd5e4mr34306215e9.5.1797938269755; 
 Tue, 22 Dec 2026 03:17:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm285770915e9.11.2026.12.22.03.17.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:17:49 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 11:17:48 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 59f08ee60c5a6587a9772fa023efa6a9183e3c9f
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 11:17:48 +0000
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6772cec92eefd745513e9cc6528d6a917938faae-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfxsS-000000007Wz-3CZN
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Bind probe
 sockets like the connection socket
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5074218065596150110=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5074218065596150110==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cq2jw9CxyPM="; charset=UTF-8

--cq2jw9CxyPM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

Lev =
Stipakov has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail )

Change subject: probe:=
 Bind probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6:

(2 comments)

Patchset:

=
PS5: 
> Thanks, all fixed in PS6=2E
Done


Patchset:

PS6: 
Thanks, all fix=
ed in PS6=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2420?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: c=
omment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dd=
ed6a840882d7753d71abb399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-Pat=
chSet: 6
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger=
 <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerri=
t-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date:=
 Tue, 22 Dec 2026 11:17:48 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels:=
 No
Comment-In-Reply-To: Lev Stipakov <lstipakov@gmail=2Ecom>

--cq2jw9CxyPM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Lev Stipakov =
has posted comments on this change by Lev Stipakov=2E</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></p=
><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?ta=
b=3Dcomments&amp;usp=3Demail">Patch Set #5:</a> </p><p><blockquote style=3D=
"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Thanks, all=
 fixed in PS6=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: =
pre-wrap; word-wrap: break-word;">Done</p></li></ul></li><li style=3D"margi=
n: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom=
: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?tab=3Dco=
mments&amp;usp=3Demail">Patch Set #6:</a> </p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">Thanks, all fixed in PS6=2E<=
/p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2420?usp=3Demail">change 2420</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I4dded6a840882d7753d71abb39=
9e7ee4b69a959c </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
20 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Steffan Karger=
 &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Att=
ention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 11:17:48 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"=
> Comment-In-Reply-To: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>

<=
/body></html>
--cq2jw9CxyPM=--


--===============5074218065596150110==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5074218065596150110==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5074218065596150110==--

