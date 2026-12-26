Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175DA606A322
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ltu2/ENJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DnICXVkK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kWN+d0uz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=T6jRTotA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kCg6VdVp/fTy1MOhBESAHoeh3gim5O8Aso9YmSM/R3M=; b=Ltu2/ENJq3qFBSfhA8BsAJ2B6D
	1/KpQNqYRnX/y3qkOE6VSBSCeX244rTS2KHpgGmiq/FMFgxVAAH3OOzDy+A7hmrYmjLIbWzZTDWjO
	/S7PgscU4xrtfoDFoGmZCCW1f0/ixJtDy/9YtS/YS9QSjTAX/Qv8BTNyIMv6uGgvcDfE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSJY-000000000Pw-3RiP;
	Sat, 26 Dec 2026 14:00:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhSJX-000000000Pp-3o89
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b+kdFwVwjQTf6TdDS+eyIzSgK9vWZFeFBI8ABA50tC8=; b=DnICXVkK6PsGpmiRiI9leLdnqF
 llMFw50CUy5iTGxg6BVU9FXZIVJWGCkHp0kW3ct+12+2Fhv7S1sZSdkEkd1Qj9bBUti7Of5v2OfwK
 Ogu3mMrzVLjyRQJ6TCvBs+z6RKNxOpDWxDau6raJZfk1w/m8RUVN32QIXwut+/lxgbb4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b+kdFwVwjQTf6TdDS+eyIzSgK9vWZFeFBI8ABA50tC8=; b=kWN+d0uzDEbeTgLKS592ZA4F9I
 i/2LEsa4mYFI6hPrhnMhPocT48pJvxwhwi9iAWHBEOr/tZ8I2rTJ1Bnu6Ilao+8CZYfOTDkK6mg+1
 YVYxVOV3/8MviNVt7eobmo2PdbDaoTj6yvirfyRDqD9rDvVzxBLy2YtWXdJXeD8BRP/g=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSJW-000000000Ol-0S6E for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:03 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so1985621f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798293595; x=1798898395; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=b+kdFwVwjQTf6TdDS+eyIzSgK9vWZFeFBI8ABA50tC8=;
 b=T6jRTotAi/xc7LmuSHAxSBQbrGosr1dkOGnxkix45S3WFL1vvsxBSa6N3sfnpPU/uN
 uOEGwAnuSdnnPML7OYIkVski0FVAVwr1qO4kBIBnjp4smw40fHs9KoNnM4P+ia/mR3dZ
 CjPebIBR065qaDy8ibafqFpJHo33/IvPfFDT696s9Vz9hNhl5gt434v9tjj0yb24iAeP
 onEEn4kHIkpxhqi+WWOh76nCDbsIRf9i+ZVmPSjRTufqfacF6pMcJEbMQkXEByG94Qzs
 dvg64kfF1pewlfWQBWTKfsrqZBROAwrNNVmq7yg+lt5yWv0OVA8OUZgIbXqZiGwAu/Px
 jXAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293595; x=1798898395;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=b+kdFwVwjQTf6TdDS+eyIzSgK9vWZFeFBI8ABA50tC8=;
 b=jVg7Ld2RV6FPTtJNzIfeCY2oWVAhha88iSqpURQjLXph4COfyWH0Im8gCJSOtwcGMp
 NslVNQ3JchGjIOXAiW9G6JLi83zatLkEOGa3r8TLQIOtI/OOwauo9XaaXsq0yFYibBZm
 fnDHHVwFCPrFp/ezAjp0S+udLScG2R/UCIDe43xn9smou435lIbrpTqSgtrJQe02JoGT
 xq6MXwAnrx3eBqbZQYEb3dMykHuJPcBtKeYw1jqMN+FchOfEnMs8ypRT0A4SnDpeZ3ei
 yawOmZnWgz3z8DGC0auTBi+HcxWDitAcc476xNazU4/GLB9DyWX/Y9H56m8zlUvKiURq
 f86Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEb8uRQKZWg3JUur1Ds1lde3S1KvwK5WY0CZjrfxmZygU+l+ZmTDamQIRfrD+HiOLDg/+AuKt5vrFAqPQJi@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF7czJSOzkwZX8IkTBES2yuenVNBAHlc38GhxR1JgMeVELfUzMW
 9UlwdD0SVADbmflEWkHK0pvX+dlCdw3xlPebkVtbxDRvrPdcdMU9c38IyYJ8mse+QuRK4cUuidE
 GQb2SVSnMcxxu7BK3rkOV+KEdILFMEZhZFIYz4AFIB6IraChtgxfywmi9xrTC7v/EVecSQF9KUe
 URK5Jffg==
X-Gm-Gg: AZFdTZf7xqHXR0WbaWwZkqIIC+6ndqf1MHRlRDYpmQbTPU7wyvtE9xqPSetd1pOuYrc
 AsZ0N//Mg9KVQWOaR+RZ6M8pVcimYxm8QOeUVI13+tU1/ov9k/B7i5zxg33fIzN69em2d92Mg8D
 kUQylmFCSXYYv6AWoez6I9uqNsYRMSfYGPRNLt62x/ZUT8Ut4KzCHOyABiO1c1McnTSZQgqZVK7
 t2aGg+hx5S+z6mOFFXMPP+K2/CcAIsppSjmBbtfr+/SewrDv6czPc8LHHsgYU0UmqY0ddEDHV14
 829jGBWp5eanUR6oCTB2/RJPX+hIYYPuGyf08AJEjGpUq5K0gNt1nOlmsTAti9dCa2C3Cmbp5oa
 ctETbIS5VtMoTm7ntEHyQZEFfl1MHk2yr3cMJgvZXjWhqmnPPRK5+fedhMWdhNVZrjlQNvY6uWH
 YmnLzSaeYzJsoXD1zzAbHFoqoqVjpDdjnVVt96Iq+MCxpfGIFVp9a+qSm021yCM1M8cnp7SXQXy
 tef5j0U4/153G8eeu32T/zGSeCyOi7XNxKMYLZlJ4UqWsmNtrCF1BJSY4M+UbQ1oyRFR2lSSrgI
 L9wPs7E2daiysgIjMu41zG6XNaXJjOSVBJVTTZSD48aed0VGsuLeTzkhMjFq5AAj6OK0pGJ5zqt
 hdvQJ9V95BkgPJULTuYUaNw+o65lZ/VkwTISsgtdwfX5yNnHF0ADrfWbOWuyE3yUuj6kndfy5Ew
 N9RycTexDNjUeW1BzOiTYyQoaG/Gi0B3syrtHjv4FpwlLoR09LLMtFqfoxwis=
X-Received: by 2002:a5d:5d03:0:b0:4f1:5bff:4221 with SMTP id
 ffacd0b85a97d-4f15bff43acmr6407712f8f.54.1798293595219; 
 Sat, 26 Dec 2026 05:59:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cd030asm47021621f8f.50.2026.12.26.05.59.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:59:54 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 13:59:54 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
X-Gerrit-Change-Number: 2483
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2483?usp=email>
X-Gerrit-Commit: 8c108a1bde98da8e07e6aa5b610dda6e99ec20c7
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 13:59:54 +0000
In-Reply-To: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
References: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjM5NTAwMDAwLkkzZDBmMTVhNTViYjhlODQ2N2I3NWE1Y2VhN2U1Nzg3ZTUyOGRmMTMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1a7eff8a157649f8c3879b4cf1091d5d3f417323-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhSJW-000000000Ol-0S6E
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: don't
 use a partially loaded CRL file
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2455438627289661410=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2455438627289661410==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3m227qDGm9I="; charset=UTF-8

--3m227qDGm9I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Nexory has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2483?usp=3Demail )

Change subject: ssl_openssl: don't use a partially=
 loaded CRL file
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 1:

(1 comment)

File src/openvpn/ssl_openssl=2Ec:

https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483/comment/3ee9ce1d_7481c00b?usp=3Dem=
ail :
PS1, Line 1418: #endif
> If I read this code snippet correctly this w=
ill now reject any CRL file that has any data after the  [=E2=80=A6]
That c=
ase still works=2E `PEM_read_bio_X509_CRL()` skips PEM blocks of other type=
s, so with `cat ca=2Ecrl ca=2Epem` it reads on to the end of the file, and =
`BIO_eof()` is true there=2E I tested three CRLs followed by three CA certi=
ficates as the `--crl-verify` file, with and without text after them, with =
OpenSSL, LibreSSL and AWS-LC: all three CRLs are loaded and only the revoke=
d certificates are rejected=2E One CRL followed by its CA certificate also =
works as both `--ca` and `--crl-verify`=2E

After the last CRL, a PEM block=
 that OpenSSL can't decode does make the file invalid, and so can zero byte=
s=2E Mbed TLS rejects a file with CA certificates after the CRLs, with and =
without this change=2E I can add your example to the unit test for OpenSSL =
in the next patchset=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2483?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
Gerrit-Change-Number: 2483=

Gerrit-PatchSet: 1
Gerrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 26 Dec 2026 13:59:54 +0=
000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>

--3m227qDGm9I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2483?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
File src/openvpn/ssl_openssl=2Ec:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483/commen=
t/3ee9ce1d_7481c00b?usp=3Demail">Patch Set #1, Line 1418:</a> <code style=
=3D"font-family:monospace,monospace">#endif</code></p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">If I rea=
d this code snippet correctly this will now reject any CRL file that has an=
y data after the  [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">That case still works=2E `PE=
M_read_bio_X509_CRL()` skips PEM blocks of other types, so with `cat ca=2Ec=
rl ca=2Epem` it reads on to the end of the file, and `BIO_eof()` is true th=
ere=2E I tested three CRLs followed by three CA certificates as the `--crl-=
verify` file, with and without text after them, with OpenSSL, LibreSSL and =
AWS-LC: all three CRLs are loaded and only the revoked certificates are rej=
ected=2E One CRL followed by its CA certificate also works as both `--ca` a=
nd `--crl-verify`=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">After the last CRL, a PEM block that OpenSSL can&#=
39;t decode does make the file invalid, and so can zero bytes=2E Mbed TLS r=
ejects a file with CA certificates after the CRLs, with and without this ch=
ange=2E I can add your example to the unit test for OpenSSL in the next pat=
chset=2E<br></p></li></ul></li></ul><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail">change 2483</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3d0f15a55bb8e84=
67b75a5cea7e5787e528df131 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2483 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>=

<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: =
Sat, 26 Dec 2026 13:59:54 +0000 </div>
<div style=3D"display:none"> Gerrit-=
HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No =
</div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--3m227qDGm9I=--


--===============2455438627289661410==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2455438627289661410==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2455438627289661410==--

