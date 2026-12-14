Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FC2606A329
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Mqmb26ti;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SACFozg+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=StypoHvy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ITiZyyjD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pS6yDtcppOk/uN1j02hq43lXQGzla+jixQ7+VaLXAWc=; b=Mqmb26tivZXoZlaVIIeKn58AZK
	ePU4z4VMZJbM7J44R0HgP0AfBxX1VAlJosqEwcAFQJ1Qn6zUWbtNwhjtVozZaBn5b2+rPyeno5fLo
	u7aBUgCdzj9A6EbxJc8CpBsD3YwkBztmk3M95N5++j2VGya6XM7vrVvxoGntr1zeBY/s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8xt-000000002z8-2MJT;
	Mon, 14 Dec 2026 16:31:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8xs-000000002z2-0vLR
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:31:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aFvbpyGa8bmIL4GrVP6KpbIzbtOQ3X3QqK7l/eamTnE=; b=SACFozg+W/BqopusbrFFtpA8su
 wZ1AM8IRLfrnlWfSMj65ZfBuRos3oWuOxWfyGzD+G12xo4LGCwtubvaYmbpz7cD0gfxr3jnOc2yVW
 zOFvnDbS1EVnEXClEbdP3CO0ly7shMGSwYFbFOdOwDLaDOSx51F+amfUBOn+cdElabxw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aFvbpyGa8bmIL4GrVP6KpbIzbtOQ3X3QqK7l/eamTnE=; b=StypoHvy6E4z+DhHHMGlmg5QUI
 y50xnXHyskiHYJSb3JWuK8yERGFGW3EJ97SAjpkgdy/nfEZRacGkA56oycRCyV9yiTS/JkTREhJF/
 YNlREjvh4yIQRxev6eLbY53fzQu96hegI3oKFAUGNfF4Cwo+7fL6t8zLfhZgnsIjuqXE=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8xr-000000001Tc-2W5m for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:31:52 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so9338865e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797265905; x=1797870705; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aFvbpyGa8bmIL4GrVP6KpbIzbtOQ3X3QqK7l/eamTnE=;
 b=ITiZyyjD7lJkJHalEb/vM/KTPHJZzkkh91Mv46jrOKl1t7sFLEmo2s6J+PvZShPBiS
 K5hgEVlHcp5tMQVRi/0g+BbwDLtNVBWQRl+TcgCfFU9/gmcJR8VwYgkw3BAF+RXdYZMD
 u9t2S3nz2Xe7sbICpBtwE58UFnpjxMyBRyO0a2zRsdhCvbPvcpB/SU2tEBy1lYyUitiB
 PjVc63Wt5An+9wvN44UORQ6sXNW18nCILKlRnIpziYisIFh13Ry0h+bVZdlF7ABOrOd1
 W3tu4mhLm75UKJVS9C9ti2KFO+plM4AljK79nFdwrFX7GfEzdw3swYrHUvrze6Qrtm4z
 ChfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265905; x=1797870705;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aFvbpyGa8bmIL4GrVP6KpbIzbtOQ3X3QqK7l/eamTnE=;
 b=ghUQnNm8wY1ZlEcD7tzGt0Qf0vN5z3ER5jqEl796/NKI9o7lpGIryyhjpY9jT6nlNg
 F7JO2LxeTmqrkySBQpnqpbl1PuACuDv8Zd/nYe6whdbUE97Y7XJZUYb72lgvYzHSnVWs
 tsQ50rCXbQ0TrUT54NSvZoDCCsx6Vq3hfuNTFKt9eoCCxbjoa7A1pyyVGsH7WhR/xX76
 kbyfnrbdTMqgnN5otZScTajIinPwWJkBwpTKpZZq3cKmVMuJIDxJTP5RRbNGob5GOkoJ
 wGEg9CooR352GmCluX38cBamQ3uSk9ryLUiCOFqDMkj1Zzfa6tH7+AQIoWmf5qouYzAL
 /frw==
X-Forwarded-Encrypted: i=1;
 AL+hErGpFx+IjIQWWveu0CGG6mt0AH62UbtcTVJifNy8x5VNLW6WtV+KWflSPM9/8tLn3K7QRmyIeuw9yMBMCbiv@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+huZi73YDlnt0aWYo41W/qFvW70WKbU+YA+GS9PdlmTlmdFNJQ
 o9pwozNOf0GaAbezMHdTS6tqcsVDqedVj0vwEs5LYkK86R9iS7HLWzbbsibOYQ6gOoRNzXDibyE
 1ZNaHVxRFR7fXPfKulMfORKAj9+eevw7SQPj5Yn2mx27Q2odxOo0vAT15d8WgcNkwdgssg0wRJ8
 laoSdMag==
X-Gm-Gg: AZFdTZf+A8htlUbqIjE6j3V5BS71MYZ6OOq1tcxxi/N1hOdcbHyROLUSl6Evmpx3wKJ
 DL2IfvgxPp8tyIBtF/us5ZgD4jWkze/bzzO0dy9E3fpp4nK24J4WhTGxSuEX0ykjpt1i5wb6BOU
 2HBx+vbDrB4oAK5wDXBC+Oj2Lptxf8SeIcMhEL5AJFqupZWvDa2fcOvtv6HJ8LzvE6NgA+ry+DM
 XrVmOc+6D2xZtidYg3iDh/tkt56ieGXull5SPw7TN4Koemneum2mTPyJ+3jS1d/SXZMQ7ASakGN
 MeGJOjnUp6bk1h2huNJDyk8XehyQ1ZBAPtfbEVIRg9StPcxXyYLtjoIM9cp7TpzunVZICIm29wL
 aPOyhDvaGQT4wi+mrzAw3JATukfu1molNhalC6IlVWlk1i5JIYIqNAtyEUOPBKe8V5omSllQt2w
 S7gDi4sVXUR65W3Q+LtnTbeLFOhJUVJjJStgQb3qqoInuAHcJxnYZalI6mGyFpYo8CJlJCDwudl
 4IuvrCwwgFY21Yjmeap0zw2hFF6hlZXM+sHzL3iSgLViMiyzru2ZZsKu1pWQwu44g77pucfkQKd
 IRygzgwbpT6KHW/hekF0sjGPA8srwFQYxAsmcIJXRRnXX4GMnC3m8+PPtK/pewHYuf7MwtGZX7K
 q2rJK9kHxmH/DLc2imN9piMw3mPRZx9nZxjhvWtgEnleaMV5ws2+3wS7TSkfHAUO6T4Stkf0k5y
 FXNpAAv8ahUzMz0NO4nO3nFg/8qTFuf6lj4bldtg==
X-Received: by 2002:a05:600c:6748:b0:4bd:8449:7903 with SMTP id
 5b1f17b1804b1-4bd84497fbdmr50087325e9.28.1797265904756; 
 Mon, 14 Dec 2026 08:31:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897a1b24sm9795065e9.11.2026.12.14.08.31.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:31:44 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:31:43 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
X-Gerrit-Change-Number: 2145
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2145?usp=email>
X-Gerrit-Commit: bb5d14ba03985edb104470c9df51ecdebd583d1f
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:31:43 +0000
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzOTU3OTA5MDAwLkk3NmNkNDI0YjM0ZTkxZjA3YTZkMTg3YjIzYTI1OGQ5ZGNiZjdlZDBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0a3833319ca4577beb3e07215f62481bf16634da-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xd8xr-000000001Tc-2W5m
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_verify: share
 fingerprint and x509 env helpers between backends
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
Content-Type: multipart/mixed; boundary="===============4118824529882644416=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4118824529882644416==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ga0ZYluMNWM="; charset=UTF-8

--Ga0ZYluMNWM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail )

Cha=
nge subject: ssl_verify: share fingerprint and x509 env helpers between bac=
kends
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 6:

(4 comments)

File src/openvpn/ssl_verify=2Ec:

https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2145/comment/278328b0_088e6f53?usp=3Demail :
PS5, L=
ine 62:     char *name_expand =3D (char *)malloc(name_expand_size);
> Nit: =
cast not required here
Done


File src/openvpn/ssl_verify_mbedtls=2Ec:

htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/53db827a_5bf8d48d?usp=
=3Demail :
PS5, Line 717:             const bool sha1 =3D strcmp(xt->name, =
"SHA1") =3D=3D 0;
> Nit: Maybe use `is_sha1` or similar to make clear that =
this is a bool?
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comm=
ent/3107b945_9809f0c1?usp=3Demail :
PS5, Line 724:                     form=
at_hex_ex(BPTR(&cert_hash), BLEN(&cert_hash), 0, 1 | FHE_CAPS, ":", &gc);
>=
 Please use BLENZ=2E [=E2=80=A6]
Done


File src/openvpn/ssl_verify_openssl=
=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/c8ced69a_8cd=
4aab8?usp=3Demail :
PS5, Line 531:                         format_hex_ex(BP=
TR(&fp_buf), BLEN(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
> Please use BLENZ=
=2E [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2145?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
Gerrit-Change-Number: 2145
Ge=
rrit-PatchSet: 6
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
Gerrit-Comment-Date: Mon, 14 Dec 2026 16:31:43 +0000
Gerrit-HasCo=
mments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Frank Lichtenheld <f=
rank@lichtenheld=2Ecom>

--Ga0ZYluMNWM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail"=
>View Change</a></p><p>4 comments:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_verify=
=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/278328b0_088e6f53?usp=3Dem=
ail">Patch Set #5, Line 62:</a> <code style=3D"font-family:monospace,monosp=
ace">    char *name_expand =3D (char *)malloc(name_expand_size);</code></p>=
<p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; paddin=
g: 0 10px;">Nit: cast not required here</blockquote></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul>=
</li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_verify_mb=
edtls=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/53db827a_5bf8d48d?usp=
=3Demail">Patch Set #5, Line 717:</a> <code style=3D"font-family:monospace,=
monospace">            const bool sha1 =3D strcmp(xt-&gt;name, &quot;SHA1&q=
uot;) =3D=3D 0;</code></p><p><blockquote style=3D"border-left: 1px solid #a=
aa; margin: 10px 0; padding: 0 10px;">Nit: Maybe use `is_sha1` or similar t=
o make clear that this is a bool?</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/3107b945_9809=
f0c1?usp=3Demail">Patch Set #5, Line 724:</a> <code style=3D"font-family:mo=
nospace,monospace">                    format_hex_ex(BPTR(&amp;cert_hash), =
BLEN(&amp;cert_hash), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</code></p><=
p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding=
: 0 10px;">Please use BLENZ=2E [=E2=80=A6]</blockquote></p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></=
ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_verify=
_openssl=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/c8ced69a_8cd4aab8?=
usp=3Demail">Patch Set #5, Line 531:</a> <code style=3D"font-family:monospa=
ce,monospace">                        format_hex_ex(BPTR(&amp;fp_buf), BLEN=
(&amp;fp_buf), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">Please use BLENZ=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li=
></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2145?usp=3Demail">change 2145</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2145?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2145 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none">=
 Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 16:31:43 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div styl=
e=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none=
"> Comment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>

</body></html>
--Ga0ZYluMNWM=--


--===============4118824529882644416==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4118824529882644416==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4118824529882644416==--

