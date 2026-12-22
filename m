Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C865606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nEOLE6O9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=T4WUIwik;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KUGUZzl/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PvHOowV+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jcxb6Q0qgyWU6EaDMumm8pvKg4YYwhlu4uplINsFhns=; b=nEOLE6O971n69wBk91U3jBg/ZY
	JLTyZTmWQnNP5b80h/pyV/D7JFFiS6BS2qb4jhYerau4YeCE2fmajklFlbl5MwkWR7Ysm1Jiw2yiV
	Cgie++J7RWYSbG+A3d9xIOWvKKD/jwP47x94xh0A/JRS5DHRAsdyeRWGUlu5+vR6ACek=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfxsF-000000000ws-2bIm;
	Tue, 22 Dec 2026 11:17:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfxsD-000000000wl-44GO
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:17:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dCMPp15z8DEjOEtMHc8haL11HGNeE9i6JDs1t9TM5e0=; b=T4WUIwikdCXvdnhbCKcbVSRl5b
 GX58kU988GAbc6zWdW/uWYslYvspwJ3SBxuVK5BH47rkXjkQ7ETssa/JtAezdjovpq8lF1b33NgVB
 ZJe3Dz/Xg2S1eIxTyHahTqCRTMlNI6M5esSkmdrx+lnGY5JaDr18cKdJIqlc3/QFGgyc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dCMPp15z8DEjOEtMHc8haL11HGNeE9i6JDs1t9TM5e0=; b=KUGUZzl/jDsDzCS40+MlsXlZFU
 XGSn2wx15ayv0b0vUN47RA+QjwtzbDkaVEnleMlLig8PGMiBX7TiScTqBLCyN0RbgiKTTlyIlqmfx
 982yL6ENG2Cuysp7kpDgz2MpvkOuhomAyp/lS87xXi9mFFJtMJgCEprwKxFdpV5pHvxg=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfxsC-000000007W5-1j9R for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:17:41 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so4191135e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 03:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797938254; x=1798543054; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dCMPp15z8DEjOEtMHc8haL11HGNeE9i6JDs1t9TM5e0=;
 b=PvHOowV+eCMgNacu33wSzxlOqSrc10xAeG6c2g9Ln/5mnoHRiUFQ99EcL52BZXQWJu
 o4ZwT0UxpObb6sHjygLrP+Xa9DN3pAlXEbwzmgA/LYbq3JVYANxaP4ozkpG0jRg9D2Ye
 rt7A0UlyO+9xBtSQuTNlmN3CtfdHOZlUu8exHphKwrQ1qLwOnF1wHOx9Ra102OX7DetT
 I31vgGYZH8K9R9afWPp5tnxNbN+Zk6XNkYCL+V4oOH+9Bj/sut4VkBi3SQ+BYMCYpFIE
 RlnEpud/h4VUy3kNkmBeaIMUsU5sNFVcm0Nx0tm0EUyI0ABZMQp0QnWwbT19/2LGwZPz
 kycA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797938254; x=1798543054;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dCMPp15z8DEjOEtMHc8haL11HGNeE9i6JDs1t9TM5e0=;
 b=TDcNXSdlt9YFEFJZCJgLldqIRlFIAitTavXKP9xvN9wsPNv4NFqlXO64jwDZ5hlSs/
 OmMWiHIq5ZRF3sj2f3EjjzLTRd3t8cvXXgSIDfY5bHGTaWDl4Tqnj/mqItE7ZsQEqvrF
 SVj2R4fJsOtwgt+G8pLAuSeEWItVhjMo3sX8sBj1dctv2ZJLJUXt6MG16m2QdjgFHRv1
 UzcsUEHOPi0OPX70S1nmEfnBwTm1drLXIAA2T82IRnFh7ejnFdvqGH3ZtxHg5cUvAKT0
 dO0dhX6st9jyXToeq5y0LRlQu9GcxR/C17uZkyts6jV+KPJ93357YfFOci92vtIaasBC
 DdPg==
X-Forwarded-Encrypted: i=1;
 AL+hErGofrDgV1HmSDg6aNHDLODHMfLd02PUvMg5qeDo68Z7a/iJNxeJ4HlAUGBofwVXY4DauulVnwfwNLg1goUT@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHId9WjSXKiqV6h35HB4o6nMb+GjmUzdypzIm1U0ggTL5n2pLZQ
 YTTJiX4EFdSsSQUfia40qOTDTu6CRFevOatz4MMv5vruVhfWf7zaX8diJB2qmw051cnNuE5oqYg
 fpV0JsZhvwFCaQVgxTqVmnpRENRl5u9Sx35oxj/NhrCQutvNjHQ+OU6eCyaNjYhez448flp+Fc1
 h2zuokZw==
X-Gm-Gg: AZFdTZd0HofyKs94Lsa3v4dr7nSiDpuAvR83X4d8LR8pyhIgK4zWWaSGrmZHK5Vv7CK
 ijKE76uCcA1CPlFjvb2xUEFvwkFZtg41qE9XqrgxewNP2B+2EtCFenjI17GpotPWonJW8qKkyzr
 /SU9rGihLXNdo7QFvHY1tGgADwwzowVP355LwLAU+JcudhK1XTbv7/J7kAgOD2sSZIs1rJdio30
 xw0kvLCnBcuDCBT/FTTXu/EOgXYQghd8iBkoqj3V8jV07QBMuhk13/Z2v9I0JlwfUoAz/VlPxke
 Dc5BxAahgSl7pKtzVzyoupHwNN0ivS+36+85u8QRJCOKJC6Gula5bcaaQC8mULEg+H8VV/q4m7j
 l04DWK4SkaJeFbt51WpPn71DTUCA1bEAdUlU5DB1SCXoSdHkgyZl2gSv0Cd5quDSgz6EjrrByJv
 yXxDFOHTO0uxn7t+CIb34HJ/wy5dsTOTJstdjRReAmFiE9AQptXmmNv2OG0VaCh7DuY3E2lLV7V
 /bjUyCs/wahtsQruVLo++D0zmyUTbTfrF1c90yVhA0m396NNXXC9AVOj9qnFHskBMqZhYdTWofL
 EllViV6FuO++IB9nWmf0buYYH0aG2CE9YyrGtwJrQkCPHQqASQeTrQhVVre1y4ESWi1czU/ZSfX
 RtVPKA6YUfXF0qhvuCBrzyxD5dGbXiECT9gsxGZ5wbqz4s75d8K7+j2ZR+E/AiwycTlyLr+Sooc
 OkS5ZmHHP8Vgo72O+6MYBytphY3+V9Ei/rG3EYsQ==
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id
 5b1f17b1804b1-4bdcf8e3bddmr29293285e9.29.1797938252375; 
 Tue, 22 Dec 2026 03:17:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134463fdesm2215863f8f.18.2026.12.22.03.17.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:17:32 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 11:17:31 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 577f4781da3e22bb39a475a38f9406f298de4618
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 11:17:31 +0000
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fa5322ba41ef7e342cd8196b4f222d489dfdcd1b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfxsC-000000007W5-1j9R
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
Content-Type: multipart/mixed; boundary="===============6646228702432622589=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6646228702432622589==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ctf0vf4SriM="; charset=UTF-8

--Ctf0vf4SriM=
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


Patch Set 5:

(6 comments)

Patchset:

=
PS5: 
Thanks, all fixed in PS6=2E


File src/openvpn/probe_client=2Ec:

htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/2939d137_a3a90894?usp=
=3Demail :
PS5, Line 75:     bool bind;              /* the connection sock=
et binds locally */
> Nit: consider bind_local, like in ce->bind_local, to =
make it more consistent=2E
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2420/comment/265f87f0_cd35d81d?usp=3Demail :
PS5, Line 252:             &=
& (ps->local_port =3D=3D local_port || string_defined_equal(ps->local_port,=
 local_port)))
> Use the existing `streqnull()` here? (get_cached_dns_entry=
() uses it for the same thing)
Done


https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2420/comment/8d90fc3e_1d669a1d?usp=3Demail :
PS5, Line 351:          =
          const struct openvpn_sockaddr *from)
> Line wrapping
Done


https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/a599ee7e_45c7c09e?usp=3D=
email :
PS5, Line 543:         /* with several --local, bind like the first=
 */
> A client can't have multiple --local statements, right?
Right, option=
s=2Ec rejects that outside server mode=2E I removed the comment=2E


File s=
rc/openvpn/socket=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/com=
ment/ec366fb3_bb1b002a?usp=3Demail :
PS5, Line 371:  * binds to, if ce->bin=
d_local is set=2E The server probes bind alike=2E
> "The server probes" is =
slightly confusing, reads like a server probing=2E Maybe just leave it out?=
 [=E2=80=A6]
Done=2E I dropped that sentence and moved the declaration abov=
e the "Initialize link_socket object" comment



-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Gerr=
it-Change-Number: 2420
Gerrit-PatchSet: 5
Gerrit-Owner: Lev Stipakov <lstip=
akov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Steffan K=
arger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Comment-Date: Tue, 22 Dec 2026 11:17:31 +0000
Gerrit-Ha=
sComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Steffan Karger <s=
teffan@karger=2Eme>

--Ctf0vf4SriM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Lev Stipakov =
has posted comments on this change by Lev Stipakov=2E</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></p=
><p>6 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?ta=
b=3Dcomments&amp;usp=3Demail">Patch Set #5:</a> </p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Thanks, all fixed in P=
S6=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/op=
envpn/probe_client=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;">=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/2939d137=
_a3a90894?usp=3Demail">Patch Set #5, Line 75:</a> <code style=3D"font-famil=
y:monospace,monospace">    bool bind;              /* the connection socket=
 binds locally */</code></p><p><blockquote style=3D"border-left: 1px solid =
#aaa; margin: 10px 0; padding: 0 10px;">Nit: consider bind_local, like in c=
e-&gt;bind_local, to make it more consistent=2E</blockquote></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></=
li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/2=
65f87f0_cd35d81d?usp=3Demail">Patch Set #5, Line 252:</a> <code style=3D"fo=
nt-family:monospace,monospace">            &amp;&amp; (ps-&gt;local_port =
=3D=3D local_port || string_defined_equal(ps-&gt;local_port, local_port)))<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">Use the existing `streqnull()` here? (get_cached_dns_=
entry() uses it for the same thing)</blockquote></p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/8d90fc3e_1d66=
9a1d?usp=3Demail">Patch Set #5, Line 351:</a> <code style=3D"font-family:mo=
nospace,monospace">                   const struct openvpn_sockaddr *from)<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">Line wrapping</blockquote></p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/a599ee7e_45c7=
c09e?usp=3Demail">Patch Set #5, Line 543:</a> <code style=3D"font-family:mo=
nospace,monospace">        /* with several --local, bind like the first */<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">A client can&#39;t have multiple --local statements, =
right?</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; =
word-wrap: break-word;">Right, options=2Ec rejects that outside server mode=
=2E I removed the comment=2E</p></li></ul></li><li style=3D"margin: 0; padd=
ing: 0;"><p>File src/openvpn/socket=2Eh:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420=
/comment/ec366fb3_bb1b002a?usp=3Demail">Patch Set #5, Line 371:</a> <code s=
tyle=3D"font-family:monospace,monospace"> * binds to, if ce-&gt;bind_local =
is set=2E The server probes bind alike=2E</code></p><p><blockquote style=3D=
"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">&quot;The s=
erver probes&quot; is slightly confusing, reads like a server probing=2E Ma=
ybe just leave it out? [=E2=80=A6]</blockquote></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Done=2E I dropped that =
sentence and moved the declaration above the &quot;Initialize link_socket o=
bject&quot; comment</p></li></ul></li></ul><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">change 2420</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4dded=
6a840882d7753d71abb399e7ee4b69a959c </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2420 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lsti=
pakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026=
 11:17:31 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes=
 </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div styl=
e=3D"display:none"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>

</body></html>
--Ctf0vf4SriM=--


--===============6646228702432622589==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6646228702432622589==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6646228702432622589==--

