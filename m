Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32045606A325
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dUyYSJIy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KwI+bG5a;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SKNWCjMK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=H4zge8NE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+o4Wm2X2dWjgDMIrfqeSiVsO5a2MRYJh4lJPaEBIcA=; b=dUyYSJIy95R1LLVsitTi/6OOUg
	QzqTPVhsF4QNqLA2xBqBXMVVcKdmyV+RbLE2lIpshcvOyskkbGFDhjWABenOcHTV32WLhDm2YzryC
	qA/sGyFxwhLz6UXGtOErQUQWiMhBLdgxmMNsR7sn0Wi4XmPHU6GZGfJ3Z0dgS5vGlYlg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYJwe-000000003E2-2j1y;
	Tue, 01 Dec 2026 09:14:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYJwb-000000003Dt-3N9D
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 09:14:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gR15sqQFvdVmcLJQo0j0aqI3bIkoRVVEYqcqqiXN870=; b=KwI+bG5ascXy5SzBhaPcM4b/VP
 5PEUICW3ERbXijfC53KaM5q3NN5yIZdMSeUF/XUeUy/OAjz5S4hWTlAEDCdPQHKukbJelri0xJX/y
 YTgFwOnqqF6apEvGESCFJS6fVOpZFTs9OE8hJ1Nt2bYMcJGIhAahqdsbrrjbsVdd4fD4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gR15sqQFvdVmcLJQo0j0aqI3bIkoRVVEYqcqqiXN870=; b=SKNWCjMKEbx8awO+3pKdQYU80t
 yk8S+KDUC031U5cjfl92z24lNaAKpFYEWodxrfTDhCKNPb7J6212+2MB9rESEFHvFyPMx1oZKXRZP
 Xdf3c/VtN12yk9II91U7SokyuReLhoVIuMGSi96YHo0wp9PJYLhChyC8SJcUh6JJrOk8=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYJwW-000000007U9-3GkJ for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 09:14:37 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so8594335e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 01:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796116466; x=1796721266; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gR15sqQFvdVmcLJQo0j0aqI3bIkoRVVEYqcqqiXN870=;
 b=H4zge8NEo29+44Bt5vtcE6h9izX/Ta5Z7XUUCcNXHMSBQ8vHUMlrUVkJRsGDTas2Zt
 qZabrXeMt1DJfuPkfcsJid3GMzTJ1Xjng5N0OzU/BefP3Muf5Ipq1sRTi5zZIg1GuTE+
 i/bEQaakgl6IMbk83PnRjj7Jb+gWY0A/UP4KLbjgqwwNlwNEYmZiqEjrGEx7z0BK0KlJ
 YmeI4mjygzeJKH+DRC/HHrUAmt1/KClyPArkjF9HdiylTGPEMVpjp7k4NyIcqPIgAXZr
 iTmCZmOGg1667r69l7N9iT3tRNk91Y7+Z1nbxIDG9jQqCnsF5q68s1v3TmcKSaO0uhxQ
 /llQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796116466; x=1796721266;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=gR15sqQFvdVmcLJQo0j0aqI3bIkoRVVEYqcqqiXN870=;
 b=AdP/VJm3zAbR9VWukzWO0XksoTKnw5gkSLGrfXlnRWEkX2gs8UygK5M3W4DR1hPtcB
 EjNzEPymozGnYtuBz24jUEnlTmHZVxJaqPVNxcUp/midgtMb4IeovdUSClTY+mQHfrh9
 S1Dn6aMjALZTEuV1NcwMgxBX0paKIoVXVpkECo4GuVARFhEthLNuc4gZCnJsrdcbCAyq
 t7To1G1qCTCTvBsJGl/uqvsKXEk+p1P3n5FQmWdKgqNPYzgRH4qTp41fWtiA+9uzFGpw
 F6JqNeXXbtS+Yi+KcK3f0VmIHLXt7IyYD4w/MGyTKNQjk3D6QJJ+hXixhdYM1LbV4os1
 I93Q==
X-Gm-Message-State: APuU4Z/aXfwavFhHJLBJ43DvWWIOieMlg955pGd1WBaRkfGlfvoxE9IK
 tt7YMiZ8yXYLkVZDDhpW1o+EeU2fByI5QLj5mNs5m9wB5wKdpPsPwCaQaKy/D3yXknzVnXfgxyZ
 7i1T7WZzCwjdrWIkbrOsmfF6xIj5CQRRKJoT/PPwfpYIRR1arl4alDtL69T9YA4uYfAQFANpPZE
 0Idw7+ew==
X-Gm-Gg: AZFdTZftI3YACSXLXbe4rJ4RUtwXH2OkRg56n2VUGxysfcF6ise3ufjK46Ipze369M5
 xzxKxy+jna84RMa0j7u/9uPKnUga1rGeKNkqccKuDQx2/nhL34mv32qr/VueqfJbxkheXUI3mLz
 X3oE/emLpKUk5080iVEzn6Hq+uTUoPl14ZPzykmGnhcRe7IE5lbZmPQ3s9fcLpWVr/17uBIyJZh
 NOIAu8reUQjvWEtssHZWaLDyechmyY2LXztscY7Th/g3BWcFggVzUrhKiUWbbwlerv5w4DrzHwW
 XTpntXEJzYB4nqTLRfbObL0sn/rk3woNHRcI1oPW2DhWm7c8FDXY8zwgqDu18M2pTOoSilj1d+/
 gsBr1I15GNRrIZqqixR/sMEAvcO4XuDW9FROd3vezkSDSt8gHuFTkKUvYG3rxetpc+wj0GwcXYd
 H3TOqTSCA2ICsjo2TFsmYgq15sdoZtvK8/TxRDC5w0VUFwWyOqzVrRaNf8MAiFLjxSH+D8k+j5n
 Y6S2uXuC+86uvaZQzOyQw4WI3yYaorOr8lnD3AiIVqigJcPs6leUeiCkAyEocfzcZQhf9J37Pxr
 8yCvIBWxJeGFyMQPQPcyQl0WG/MuCMPF6abc8tUghz2vr/tVhzgzj4E1HQFa7/97qmsZ7PwQOnh
 xLIl3aiycQ7eWR34d0qEiY0hWy15bhY6NZ3eXjWoE+6rULW31/Mw6u2E8zRveL1eY2zAyFNoO5o
 VeE+Atp4iqc19efg==
X-Received: by 2002:a05:600c:4e0b:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bb887fb66cmr774312695e9.5.1796116465563; 
 Tue, 01 Dec 2026 01:14:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9066f6e6sm512593215e9.3.2026.12.01.01.14.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:14:25 -0800 (PST)
X-Google-Original-From: "Name of user not set (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 09:14:23 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 11
X-Gerrit-Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5
X-Gerrit-Change-Number: 1859
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1859?usp=email>
X-Gerrit-Commit: db37f9852f23ac437ee58ef27727981dcafcd407
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 09:14:23 +0000
In-Reply-To: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
References: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzI3MzM2MDAwLkliMDliYWZhYmY2MTJlOTUwMWVhNzU3NjQ3Yzg2YTQ1MGM3MzIyOGE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f09af526d937d91e40d4517c51cd53839709a2c9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYJwW-000000007U9-3GkJ
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: Add python scripts
 that demonstrate using the mangement interface
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Name of user not set \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Name of user not set \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6352420699177565160=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6352420699177565160==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PPXsPOPGWs0="; charset=UTF-8

--PPXsPOPGWs0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Name of user not set=
 #1000061 has posted comments on this change by Arne Schwabe=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail )

Change subject: Add p=
ython scripts that demonstrate using the mangement interface
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 11:

(2 commen=
ts)

File sample/management/omi_client_protocol=2Epy:

https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1859/comment/a3605c61_5b05e17d?usp=3Demail :
PS5, Li=
ne 66:             flags =3D "6"
> I feel that is a bit overdoing it=2E [=
=E2=80=A6]
Acknowledged


File sample/management/omi_client_protocol=2Epy:
=

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859/comment/a377514b_e447a6ea?=
usp=3Demail :
PS11, Line 29: from sample=2Emanagement=2Eomi import Connecti=
onProperties
Shouldn't this be from omi import ConnectionProperties? Will t=
he current import work?



-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1859?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: Ib09bafabf612e9501ea757647c86a450c73228a5
Gerrit-Change-Number: 1859=

Gerrit-PatchSet: 11
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-CC: Name of user not set #1000061
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 01 Dec 2026 09:14:23 +0000
Ge=
rrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Name of us=
er not set #1000061
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--PPXsPOPGWs0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Name of user not set #1000061=
 has posted comments on this change by Arne Schwabe=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail">View Change</a></=
p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>File sample/management/omi_client_protocol=
=2Epy:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859/comment/a3605c61_5b05e17d?usp=3De=
mail">Patch Set #5, Line 66:</a> <code style=3D"font-family:monospace,monos=
pace">            flags =3D &quot;6&quot;</code></p><p><blockquote style=3D=
"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I feel that=
 is a bit overdoing it=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">Acknowledged</p></li=
></ul></li><li style=3D"margin: 0; padding: 0;"><p>File sample/management/o=
mi_client_protocol=2Epy:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859/comment/a377514=
b_e447a6ea?usp=3Demail">Patch Set #11, Line 29:</a> <code style=3D"font-fam=
ily:monospace,monospace">from sample=2Emanagement=2Eomi import ConnectionPr=
operties</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word=
-wrap: break-word;">Shouldn&#39;t this be from omi import ConnectionPropert=
ies? Will the current import work?</p></li></ul></li></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail">ch=
ange 1859</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ib09bafabf612e9501ea757647c86a450c73228a5 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1859 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 11 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: Name of user not set #1000061 </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Tue, 01 Dec 2026 09:14:23 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Name of=
 user not set #1000061 </div>
<div style=3D"display:none"> Comment-In-Reply=
-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--PPXsPOPGWs0=--


--===============6352420699177565160==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6352420699177565160==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6352420699177565160==--

