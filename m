Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F132606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m8BgaC0O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dgsDlGJc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FVgM8bxv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=A20GLnxN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nv7ePKHoK6/idMxfl3I6Q25NTdCZlG4K8rsaW7veNvc=; b=m8BgaC0OlUPZFRoRFmfmQaDbII
	Ra/BX1eDUiQKn9So+PIHJx5TdseUwhzUHH9KYc81bC8lYjcxGamx6aGdP+5qPoVcbmexwRY59a8Ru
	ubprCD0AVKRhWEa/pB8KQkkc5xc8pu4EFQ+J3gD+o93cJzpA1HAcq9OWgFRypvDtqKb8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbbki-000000001V7-0MZA;
	Thu, 10 Dec 2026 10:51:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbbkL-000000001Uk-3BoZ
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:51:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uuKVlM+jCezNp2jedVoauPqEwIL0PD0KmFy9WZqgf4I=; b=dgsDlGJclm0aoYJ1qFgxKVBO+1
 /fIijviRrnvrG1cYUXQXVGWljeg5K8gTIXlQWbvJ+kr3TaA6wsC+MeQals8R6r8gIbZ2KwsK1EXvD
 DkOuZObhQbvqgU6qGC8E1LAIGSWkNQuHR7TIRgA80JA2JZDZcV24464fW/+IeDEHXPDg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uuKVlM+jCezNp2jedVoauPqEwIL0PD0KmFy9WZqgf4I=; b=FVgM8bxvWaFu19SCCMzqgGCOkN
 Auz6AQgbs1K4qoxT7m+rPU9Oob1kImoYL3xPBBcnOKopm7wZLl0SWN5tL9ZjThj6E1lJJ43S9M4r5
 SId5XXCoHvuTaG4TjgyOFEPqzA8KvT+1pmHmt5142n37IjCsKLHlQov5xRtNLs6uNVwM=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbbkA-000000003pe-3Fis for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:51:26 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso963888f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 02:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796899876; x=1797504676; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uuKVlM+jCezNp2jedVoauPqEwIL0PD0KmFy9WZqgf4I=;
 b=A20GLnxN0C+JYFo6QEYd3lhmjkSo7vJ0zoaKa/SY9K94icbxEvS2hzdjsOWCMTPwDv
 8TwTvlNJvKItUe11Xk0oMV9QQliGEQ0BkWs5mAkyvLxEVTDWs7izTSs3MaxVjjtPNZAx
 Yy4Gn8x7GWcAmTgZjvUjMp83jeDZnIrFPUECGkB0om4rQ840KB/If+qt9bLbFPrS4d03
 eVcQehNcOa0X5jnKV5VVDJgRvvUHx6czVaTypcDWMIScSnYivlcwxo7kTd8bFvCOjhWo
 vrtfjv+3Yh+vrqOdmgYEJnyERgTHWp0Fcyizo0+W890Sbo1y+LYzxUQkdmJI8vkshZV3
 ubYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796899876; x=1797504676;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uuKVlM+jCezNp2jedVoauPqEwIL0PD0KmFy9WZqgf4I=;
 b=2dyZ3Lrmnw3SlWG3gBUNnT5cZD2qR9G3biqqN1bGouHLrhd4Mj/fBUO4xori3qZ9fa
 cRGoyvFBb+LISjK+dxk4ThvMF8Sl3gechUcJca/UFUr2mu78doIvp8axVn6t8Gnegrcd
 z4b0XY5tLpGC50G7l8cVPjHIWseqWYEaaoNr1bIcnOUaClWblaqrJsnXotFhh5aWCqrZ
 aZyJ+mHg1lor7DPFDbcuqR1SsOADU2qhD9AtOUOZAwgMys0VdH6DO17bI/vRVEuj0bsS
 RgGgA+Qw79QI1NIwcZBH1I9Nb8vMOd11ZRmsD2VmN/LrmFHJAERMKAR5ai6m4hbX/z6G
 Y7hg==
X-Forwarded-Encrypted: i=1;
 AL+hErG/eswjtwNy4EGBgCf1MG6vZ8iRTZz28PNk+HPn+Gm5if6W2bGKLfzNgmwkdhHjlhvOMpcxqmBPOIjhEyKC@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9IUd5kUSTNGksyrX81CZsFO52Ghd/ArYi385lREUJIL/5BGcI/
 TaRfLuK3/KHN/8QO2dJUIJ4pQzeWAkBtb904rt2Nr0OLFN+rWCmWayWgHQYIWuCl2SXDLo0y83T
 9GVN4xewEendfAYfR6ULYq8J2DRys955R8uhX7j8QS0vfDcW8M3eqKistnmzXnaw8oZmMiI33W9
 rtJBefxw==
X-Gm-Gg: AZFdTZcXLRRa8Rmb1DkxxZM2o6vP3KucMIHMf0IhT2ja/HhBM7825vGM2e2seXfHDsv
 gzHro56F6rf0AAlJeab3tpvE6o04XR5ahvsD34FjNaN7aDvoL0SfnKZxfa53xpuvgCQBSV3Eoon
 fAbjjjunZQ+47uAOL0D5oZfl99CIzMiFi+G4ZchT/OtxzMTnZLRTJZ5zIbU2RGIHFDbD2SxjdGV
 TdH612qEE2/JldEWFzpZt3vBhE6f0ocAOPmvB1FR8HxPH37HWXXooVmguQRSxvNGZ69tdkHHvPM
 bow2Dz5BmTexILkOzaP2edGezDUbFPRWT4CEPWWRo3UVvGR0flxGmglurVcGzBEBPXrEe1IfQaM
 WrvalhOBfjV8dEqgtWZEZIyJ+FFvGbwtqkRHZ4WeUGTcBEK1VCJqG08KO9Je4RYUip1k9REDNoe
 tYgZr1ezFDVy8buRqTA3BQYa9Z8jx8u6fzVY9WSfsrrVYapWY08KWnnbDZyzfNVuFAJ7UbZP1Vl
 ywmngb5BdI4HHYLgLUfZv/O7J8W7o2b+LFtO/WZMEuoO5VndWevUnlQ1+yA+UsrraU0ageCZjjZ
 a21xrK4r1isO8Yo3ThrtUiyWJBJDVVwR6Wo5X3Xyx28wcjpG+ybHU0epYipUXsjHaSGeHiAs9Li
 c6WHo2r8XPclPIqW3PFO+othRbp84KzOXq72MFn4zvxfttEZkICESrF8QbAzNHbySUrxs5lSsh2
 b0hG+izBpLym0ogKIlHv/xzDco9G63sc7cfC19
X-Received: by 2002:a05:600c:8581:b0:4a2:e0c:2b0a with SMTP id
 5b1f17b1804b1-4bc0ed11516mr88153755e9.16.1796899875546; 
 Thu, 10 Dec 2026 02:51:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298aa84fsm12236998f8f.45.2026.12.10.02.51.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:51:15 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 10:51:13 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 10:51:13 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <af56e6a79ce0d1f458e53025a51b6bcedbac5c04-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbbkA-000000003pe-3Fis
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1437091838147124689=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1437091838147124689==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="N94jWK4ASJg="; charset=UTF-8

--N94jWK4ASJg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Max Fillinger has posted comments on this change by Max Fillinger=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail )

Change subject=
: Check sscanf return values for remote-cert-ku
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(2 comments)

File src/op=
envpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment=
/a6aba410_6ae0e930?usp=3Demail :
PS1, Line 7401:             int ret =3D ss=
canf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
> `%x` accepts input w=
e should probably refuse, or may produce undefined behavior (e=2Eg=2E [=E2=
=80=A6]
Is sscanf undefined behavior if the hexadecimal value doesn't fit i=
nto an unsigned int? That's horrible!

I added the > 255 check below to cat=
ch invalid values, so the only wrong inputs we still accept are ones with t=
railing garbage that gets silently ignored=2E And possible undefined behavi=
or, I guess=2E

I thought about throwing sscanf out, checking that p[j] is =
one or two bytes and converting them manually, but then something like --re=
mote-cert-ku 0023 wouldn't work anymore=2E


https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2416/comment/84e74b6d_cac71cb2?usp=3Demail :
PS1, Line 7404:  =
           if (ret !=3D 1 || options->remote_cert_ku[j - 1] > 255)
> We sho=
uld probably also handle the `remote_cert_ku[0] =3D=3D 0` case (which does =
pass the current check, [=E2=80=A6]
I thought this was OK because the remot=
e-cert-ku is a minimum=2E That is, all the bits that are 1 in the value mus=
t also be 1 in the actual KU, but the KU may have additional bits set to 1=
=2E So "00" should match any KU=2E

But now that I think about it again, I =
guess this also disables the check that the certificate must have *some* KU=
=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1d33d=
72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet: 1
=
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Com=
ment-Date: Thu, 10 Dec 2026 10:51:13 +0000
Gerrit-HasComments: Yes
Gerrit-H=
as-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>

--N94jWK4ASJg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Max Fil=
linger has posted comments on this change by Max Fillinger=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Chang=
e</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul st=
yle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2416/comment/a6aba410_6ae0e930?usp=3Demail">Patch Set =
#1, Line 7401:</a> <code style=3D"font-family:monospace,monospace">        =
    int ret =3D sscanf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_=
ku[j - 1]));</code></p><p><blockquote style=3D"border-left: 1px solid #aaa;=
 margin: 10px 0; padding: 0 10px;">`%x` accepts input we should probably re=
fuse, or may produce undefined behavior (e=2Eg=2E [=E2=80=A6]</blockquote><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Is sscanf undefined behavior if the hexadecimal value doesn&#39;t fit i=
nto an unsigned int? That&#39;s horrible!</p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">I added the &gt; 255 check be=
low to catch invalid values, so the only wrong inputs we still accept are o=
nes with trailing garbage that gets silently ignored=2E And possible undefi=
ned behavior, I guess=2E</p><p class=3D"blocks" style=3D"white-space: pre-w=
rap; word-wrap: break-word;">I thought about throwing sscanf out, checking =
that p[j] is one or two bytes and converting them manually, but then someth=
ing like --remote-cert-ku 0023 wouldn&#39;t work anymore=2E</p></li><li sty=
le=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/84e74b6d_ca=
c71cb2?usp=3Demail">Patch Set #1, Line 7404:</a> <code style=3D"font-family=
:monospace,monospace">            if (ret !=3D 1 || options-&gt;remote_cert=
_ku[j - 1] &gt; 255)</code></p><p><blockquote style=3D"border-left: 1px sol=
id #aaa; margin: 10px 0; padding: 0 10px;">We should probably also handle t=
he `remote_cert_ku[0] =3D=3D 0` case (which does pass the current check, [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">I thought this was OK because the remote-cert-k=
u is a minimum=2E That is, all the bits that are 1 in the value must also b=
e 1 in the actual KU, but the KU may have additional bits set to 1=2E So &q=
uot;00&quot; should match any KU=2E</p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">But now that I think about it again=
, I guess this also disables the check that the certificate must have *some=
* KU=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff=
38bca6561198d29c8f53d </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec=
 2026 10:51:13 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments=
: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div=
 style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt; </div>

</body></html>
--N94jWK4ASJg=--


--===============1437091838147124689==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1437091838147124689==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1437091838147124689==--

