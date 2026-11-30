Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F84606A32E
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XwCJGR/L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cqAuav1o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UhV0JSHQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VtMD/Kqs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RBL3W68bcio8DBSrLLjjPUgtZy0GeqrD2OHAORpMAWY=; b=XwCJGR/LJxw/4ML0XPLPbwUgEq
	CJR+4r+mh2jWhrvQ5oxtjV7AW2CzNW4/fVqT66/p+eVgcuoiJmhw3uSI4y4FgRBPBXcKcUlCdBiCB
	60Z3phb9YfuxoV6p8ZuT0MEfBiotCn54gNw+KKUSKxQJWrT9ZUp9XgrwHmw71EnfxFJg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXwhI-000000000Vt-0aHG;
	Mon, 30 Nov 2026 08:25:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXwhH-000000000Vm-15XB
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:25:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DDqgRXpiYQwBbnvOLBxhX8iuVOs3qDwuYSqG6gVQJaQ=; b=cqAuav1o4871DGvto0c7cjeP3R
 wEJJdeaG1CjyeHLsgzmbN2tzb+ft/9//yMyNfJ+R5vKOpTIajrmDw4kx2WDtxzSHL5kFf550TFHS5
 uFbvVEW/uy2OJapffBSA4Wxpny9+InOBOXREo9fP3DcNeBFNIg5wl+I4Y0KuF354PCtk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DDqgRXpiYQwBbnvOLBxhX8iuVOs3qDwuYSqG6gVQJaQ=; b=UhV0JSHQ2l9caOH/fzQlWC1bVL
 wtkFUAwD5L3/L1lYOvRl6E06r6xjiuWKTag9sK6WMUmLexv6IApMmJJmdR7a4pUz2fIf9nIHEHPcL
 9wA0H6uRI3xl7jQ7r7iQCFcz3BImMEZIvDVF3IaXYV3TYpLIWL4mmKH/a/rIRGoVB2T4=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXwhF-000000003HZ-1Un0 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:25:15 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so8544116f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796027107; x=1796631907; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DDqgRXpiYQwBbnvOLBxhX8iuVOs3qDwuYSqG6gVQJaQ=;
 b=VtMD/KqsZ6IWZw0qSrNlgEBlLkmb7+9cIeDHKdJjeAwOaAem6v4zX53816n1pMYltA
 lvYz/uUwdgGZNcX7Tqdur27fvfrEoQJkl59dJP/aTM++6DI4KXNfvcPjL3qIwo5PM3Wt
 rXb+bu9iarHVpa3gQZ5CYYWiQJilC8JaDrSjg4LmG4xjWVOXGt8BXuMygJ3Jr5335mFw
 rNCmjzxBdTMkXj7I6sSuqjE/Slt1T/TUC/aeuZsuwwGwya1R2cwRqFYtdApcaRxKRwLo
 44JoHpCPNP5gNTdSIpG7MvtfxFTdBmHN2cnVGdbzR+Rif1EHYv4rPIqTAjrBb8DmuZ9b
 hgUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027107; x=1796631907;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DDqgRXpiYQwBbnvOLBxhX8iuVOs3qDwuYSqG6gVQJaQ=;
 b=1PMIyMyeDBjytnXXtWYlnLmfGpCO8DU2jbrr/MpIsU2Ow1cUp3QMBweA8sNXcFZy+M
 NJOyivfkYgrBpECPRxME6P80XyRXfA1KpNQJOK4vxD64obzap+6c0H8f+s6iGGLuXEVs
 guA993hIlVXRkWIgYwdWDM4OI0hyJ92SblJWDWmmEmSgFU/pv+N7kiAbqGAYBgi7JVEW
 b2geygGLlvzyu4DfEcVCEJseFsDD6O5QtXozKVp+BM2/EfLuqhBwgzGfVprdmTcMRQ+o
 myhYY+3x7ZX0J2mJzzh38/kCdkY91WeCXNWaIlbDAox5A5aPi6kdl5EC+lvllYNcoYSE
 F0/g==
X-Forwarded-Encrypted: i=1;
 AL+hErG/hdHGNx5tgxHQT3E13pmkYBCwOU7UcBCTi3QiECoH79b5VIpPUtWjbdN8xO8nwcR9UFdb//dUpSp3W3j9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9rR0jjq1QGSITPN+ppSLgvMxQySUGZdj2YJ3Oaz1ehUWLfnmU/
 25vGJHUqBo5iWKlnjuOZFBL1WDlqAdwd222m2aJ94xAD88k74Vi+8m5eu679N6I78K3NSyl8yA0
 qgOtFDLbSRhr6D2tijtOay5JviU78kLUrXLc1vXwAi8tlSuG/Uy7/+10W5hcJqKO2Fs+T
X-Gm-Gg: AZFdTZdx/Ds3rQJ6gu4OEyEShXg6ivc/8hqD/B32shxNrL0ApLXTS/UcWNNkb7iVSgO
 62yJglK31eM12TgZl2PQtUJqJWbOGnWXfl71fyAZvT0PFsxOcpQNwKVQE6B76a5mJgAMyce+wV9
 cZr7ZwoxZAcapRsL3mHfzk1xOjpv/BIDk4OFyArPdzX3CJ0rQCbAp/h7jcj/xQMu0wIU/UbC3IJ
 UWFKS918RzVyqSnl8v1vzv5u8DU6026Z4YKwcdWqE6xAKiw/sYPM5FhZjbqP9yBhFLGFDpUPasS
 e+9Gdd8WMaqVXgQ5FeqAxOUAJiF2B7iwghQMknmTffqAu8ZcoQMTM4R1IYuwhzWHHVRbRutSARp
 AMHKDez+s4N9ltDRapypX/kO2nwyzdGmp/DVk1pUEYUUkEdicgbblUkJJ8eWWtyu+g79Lt3QPL1
 tzLRsnV+F6SQdp7em8rkkPUwxcycQ/EPniVgpf6To0pmfdQjaISnkHjP4F028Qo2ewdOra8TiHp
 lVjJTzIZB3awQb3zBwP8aWPc6cngGt/IhJtd2adJQ0nwWjuSwsgCMVk7jYhpMrVBsdYYlIWawGT
 pgEoiemyzZvL41GXLv//1k5BAQOoIqILgDSV8+OeQ4iEl37WMDllyWyoZ7ZunexCI7yxvc0jLZ0
 /T0gn9Q69oN9AroggCRVB3/FEsWTHS+ng1SsEP6i6g+NcneeJlyu1KSc3eP4fZqUOMfeyLnoDNj
 4XvqYFL+WcyUvA6B8=
X-Received: by 2002:a05:6000:61e:b0:4a4:7328:21f1 with SMTP id
 ffacd0b85a97d-4abb19c020emr57003373f8f.24.1796027106326; 
 Mon, 30 Nov 2026 00:25:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm63523638f8f.44.2026.11.30.00.25.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:25:05 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:25:04 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5ea90594493ab5cb858f7495f773e080b379e8e8
X-Gerrit-Change-Number: 1332
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1332?usp=email>
X-Gerrit-Commit: 5c89829607648f1177649dab0ad395c1bb625509
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 08:25:04 +0000
In-Reply-To: <gerrit.1761818969000.I5ea90594493ab5cb858f7495f773e080b379e8e8@gerrit.openvpn.net>
References: <gerrit.1761818969000.I5ea90594493ab5cb858f7495f773e080b379e8e8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzYxODE4OTY5MDAwLkk1ZWE5MDU5NDQ5M2FiNWNiODU4Zjc0OTVmNzczZTA4MGIzNzllOGU4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0377fa161ee2e83913a3907d20cf85a45c0e05c0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXwhF-000000003HZ-1Un0
Subject: [Openvpn-devel] [S] Change in openvpn[master]: win32: ensure plugin
 dir has the trailing slash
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
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7533834766400494541=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7533834766400494541==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="18dNHmbY3xs="; charset=UTF-8

--18dNHmbY3xs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

L=
ev Stipakov has posted comments on this change by Lev Stipakov=2E ( https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1332?usp=3Demail )

Change subject: win=
32: ensure plugin dir has the trailing slash
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Patchset:

PS2:=
 
This is now obsolete=2E It was superseded by #1736=2E



-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1332?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: I5ea90594493ab5cb858f7495f773e080b37=
9e8e8
Gerrit-Change-Number: 1332
Gerrit-PatchSet: 2
Gerrit-Owner: Lev Stipa=
kov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ge=
rrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: Selva Nair=
 <selva=2Enair@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Mon, 30 Nov 2026 08:25:04 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: No

--18dNHmbY3xs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Lev Stipak=
ov has posted comments on this change by Lev Stipakov=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1332?usp=3Demail">View Change</a>=
</p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1332=
?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">This is now obsolet=
e=2E It was superseded by #1736=2E</p></li></ul></li></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1332?usp=3Demail">ch=
ange 1332</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1332=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I5ea90594493ab5cb858f7495f773e080b379e8e8 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1332 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stip=
akov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doe=
ring &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 08:25:04=
 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<=
div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--18dNHmbY3xs=--


--===============7533834766400494541==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7533834766400494541==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7533834766400494541==--

