Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EB8606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DcNFbmIa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PkbmYEfO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H7dq1TqJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CY9wKmwY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=48IpsD3DArb8+OECOGGcHX+8nVphnCTssdOHoSMnNtk=; b=DcNFbmIa0VJMHfM4kupVGOAokX
	ffl4/5OKRzxa6lDAf4IzbB2bLGwAUIC+O6YsMIASMYwKj+k0rXuh4wM3HjDIky4CRPq/7F/lZtbZi
	Y11+UDvWXxYP4nTzFZC1VHcHyC9blavCr7Kv69G+fR5JAadCxaY+JQ+8hZ89MjO63+tA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh5gA-000000001VM-3l2P;
	Fri, 25 Dec 2026 13:49:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh5gA-000000001VB-0NUU
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 13:49:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pBLny3WfP+3yQDPy2hJ/bYk2duCcOOqoCpCfYF+YwHg=; b=PkbmYEfOQL2Ex5qRzouEwFYytn
 iXm8r1I0eiTDaKCgCvnEaaW+oIYm/EhkylGyG4EXHdUzf+kBjWPIbaGhCi3YkhKKFE42lROvD7kss
 zNAuY7mI9TIAjgJP6lFqyZP1ZNeQBw/wkO9MMA+3Cbtd6342EMD32To9fft2uKOcakbM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pBLny3WfP+3yQDPy2hJ/bYk2duCcOOqoCpCfYF+YwHg=; b=H7dq1TqJxFdQ3qecdWtSjt7pHt
 a2pmLHOfZWl9TA7VtXGA1zbPjF3eF2HJ+GBqfQ22SZijIhieQrH/H+LKvO7kLcOjRnabKDvLBi0+a
 109Yxz5BQJfLW8mjcz/TXCx4gHAtSbLp+s4uJRtiF1G6wlsKea0O+9GCKZDDIC3fgOYg=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh5g9-000000006FP-1D9s for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 13:49:54 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso29885565e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798206587; x=1798811387; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pBLny3WfP+3yQDPy2hJ/bYk2duCcOOqoCpCfYF+YwHg=;
 b=CY9wKmwYqdjFQWCSs/RSnh+NUtONS2P/HYRWDS4sk5BlG9LdKf8qGEo/ejvInhOmJU
 arVUpZOtry8cv61QMx5ieY7JgB1ZSzoqisQpgidJRhUQJameoLQg+zn5hClWU0dEn2sV
 yK1bwxHuJBV7l5/Zex9Gq798B4Oy0svfg7xECBok197z2UTZPBcmKx1pGOclk7WAthHD
 2ORDdaw6vsCKf87JMgKFPhUFH09UqxrKr1h4NNTrW9v5SJSXaJCjsWi14B89cHxJEHHb
 mTGcIWK+n04WUf6+92NLnjOtW0tuTP5JTaqaJkJ8v4eS8Vbsg1+fRyGg2NOEd1KTu+MW
 loPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798206587; x=1798811387;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pBLny3WfP+3yQDPy2hJ/bYk2duCcOOqoCpCfYF+YwHg=;
 b=vMd5R6wbGJOUwjK8YWsYWS2ZK11qezzQJ7XLJs863iQd1NQSL6C55bOdzUtB3wQy/5
 mr9YdhFCYNZWesIDrTSK9UlJ+ZYBI5dtSWrUTB2iGf8lcMmRh8sOpJAUWdvO6Iu3Sm8u
 vbiQqn8D9NnIw3hAiopYtzL/h9D6CLi1UMki1bdOCDxDhNK682apNVVr8Ba4LGZdm94Q
 FbfyVZWnV+0R7ukmIMtjnhp6t492Kvg6B6MWEZAXq4INRonGo5r8M39eRtcrY0VUp37X
 eTcFfaQFowdOukjBDnKDfe97JBLspgHWmhPmkHO5f86Wyhz/i48EXlslAA7uint3CRww
 x6GQ==
X-Gm-Message-State: AB4q+uEu1ZbY29Dz2buDPRx1zgw9cNo31wiKlMReA3X4eA5bTG5tFRrh
 +HqCIYZdC3OM1WZXALgrf2yg8S+x3XDp/ejcgXIdPFtFS+16ZjNPJReOO6TFIIZTYVQ74hVNCfM
 /nyQK/4ycnlSy6KHeu0NlnWi/oOUNa+ezTRRV+lcqzBu2tU1i46aKurWWa40fLUtUtz4kQD9zsu
 siYMEBEA==
X-Gm-Gg: AZFdTZfV3ZqD0TXYlo5loASn3PsE7GAvRUQGNv4OSqV9SRFi7vsSEzhLd4Xqyt9TnJp
 uOj/Q2edvlU805k87sfLAuY6NJ5OyUCKopiVNMEC7z9JAet6KW/oNhO+sh+A6+u6tVqDgdwZwLa
 AXNqWU0RylGE5zhgYnWM6rfLSwD0sEAWumQYcF99JmHfR6VqLB2o4K1dxj6+q3kDfnNca0lhpu6
 RAX3NlXErIx3Q8vZEgXqVSIFVnP4/kNykhg0q6c/SjcqjV6E7+3N60VaibHdsECrkVo7UknM1WC
 f1G58wWM4HUk0zXIE7YNfZa2VB+2fTxfkkaSSCbCyqaxxAtzZ+HP1iKfCNAQoRS+er1UF8RFEBB
 6i+TVv4AAYL55aSCZp7lBGW8Pu4C549JAts0dOIC5DIj6b/FxVJRK3t4HGqkKMk8oIWNnDEXoet
 G1Xq48GY0ezX2qJFgw7WLOG6NhJQMrPu/lQMPljm9O/0q+QQK8y6LtHBoT0w9MGEC/N69DJOizO
 jCcF8Ce6LT6XA6d000E0oKAgH5Hozuzg2UuFQ5iOqPPUqBSN/fvQqIi3O+Ny6rZDo56NJ6obYAv
 lxTCQlxNuUDNrbZFtjUeuDO+6EmalUmj5yyt0uV7dVzH0zFVe1dkin74jJsaznLT5SY8ayGS80T
 eQsxq1C8iuMhwibyfGsqSpsWRIpFsMCZ2MNi62UX6bmBQCPl0a8seoh8myCb91K/wYmRjrublkk
 PtM3T++vyf63PNzvl9+ctr5PqGhfO8/2sB4OFksQ==
X-Received: by 2002:a05:600c:a11a:b0:4bd:7f96:5eff with SMTP id
 5b1f17b1804b1-4bdcf8914f9mr152367955e9.10.1798206586246; 
 Fri, 25 Dec 2026 05:49:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm512769975e9.7.2026.12.25.05.49.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 05:49:45 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 13:49:44 +0000
To: Nexory <NexoryOSS@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
X-Gerrit-Change-Number: 2477
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2477?usp=email>
X-Gerrit-Commit: 3dbce28a5296eb2411c2e7870c11146e956673c0
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 13:49:44 +0000
In-Reply-To: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
References: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTkxODg3MDAwLkk3MzgwODhlNmYzNmU4ZDBhYTQ1NWExMGY0NGU5OTU3YjFjYmVlNTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c38b2c9c413c80b9c089c59861a4418e7b8dccca-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh5g9-000000006FP-1D9s
Subject: [Openvpn-devel] [L] Change in openvpn[master]: ssl_mbedtls: support
 --tls-ciphersuites
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 NexoryOSS@gmail.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3569716372640786197=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3569716372640786197==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HJQd3P9dF4E="; charset=UTF-8

--HJQd3P9dF4E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Nexory=2E

Arne Schwabe has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2477?usp=3Demail )

Change subject: ssl_mbedtls: support --tls-ciphers=
uites
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1: Build-Request+1 Code-Review-1

(4 comments)

File src/openvpn/ssl_mb=
edtls=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477/comment/beb37e4=
4_898e5194?usp=3Demail :
PS1, Line 222:  * TLS 1=2E3 cipher suites in --tls=
-cipher replace the TLS 1=2E3 entries as well=2E
This comment is hard to un=
derstand=2E Cna you rephrase it?

It would be easier to understand if you s=
ummarise what this function does=2E E=2Eg=2E that it combines the tls-ciphe=
r and tls-ciphersuites list into a common list to set to mbed TLS internal =
list


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477/comment/a7490d33_34e=
5936e?usp=3Demail :
PS1, Line 230:                                         =
      : mbedtls_ssl_list_ciphersuites();
I feel this not the best design=2E=
 Instead of keeping the current logic of setting TLS 1=2E3 and TLS 1=2E2 ci=
pher with two functions calls via tls_ctx_restrict_ciphers_tls13 and tls_ct=
x_restrict_ciphers it sounds like for mbed TLS we should combine the two ca=
lls into a common one and not  try to emulate the OpenSSL logic by parsing =
and updating the current list=2E


File tests/unit_tests/openvpn/test_ssl=
=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477/comment/6fb9d6bc_74d=
ed024?usp=3Demail :
PS1, Line 59: #endif
That should not be necessary=2E Wh=
y do we need that include here?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2477/comment/c4945877_8c40ecac?usp=3Demail :
PS1, Line 351:     if (has_t=
ls13)
I don't think this is the best behaviour and is also a bit suprising =
that this happens=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2477?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
Gerrit-Change-Number: 2477
Ge=
rrit-PatchSet: 1
Gerrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Nexory <NexoryOSS@g=
mail=2Ecom>
Gerrit-Comment-Date: Fri, 25 Dec 2026 13:49:44 +0000
Gerrit-Has=
Comments: Yes
Gerrit-Has-Labels: Yes

--HJQd3P9dF4E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Nexory=2E </p>
<p>Arne Schwabe has posted comments on=
 this change by Nexory=2E</p><p>Patch set 1:<span style=3D"border-radius: 3=
px; display: inline-block; margin: 0 2px; padding: 4px;background-color: #f=
fd4d4;">Code-Review -1</span><span style=3D"border-radius: 3px; display: in=
line-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Build-R=
equest +1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2477?usp=3Demail">View Change</a></p><p>4 comments:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/=
openvpn/ssl_mbedtls=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477/comment/beb37e4=
4_898e5194?usp=3Demail">Patch Set #1, Line 222:</a> <code style=3D"font-fam=
ily:monospace,monospace"> * TLS 1=2E3 cipher suites in --tls-cipher replace=
 the TLS 1=2E3 entries as well=2E</code></p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">This comment is hard to unders=
tand=2E Cna you rephrase it?</p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">It would be easier to understand if you su=
mmarise what this function does=2E E=2Eg=2E that it combines the tls-cipher=
 and tls-ciphersuites list into a common list to set to mbed TLS internal l=
ist</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477/=
comment/a7490d33_34e5936e?usp=3Demail">Patch Set #1, Line 230:</a> <code st=
yle=3D"font-family:monospace,monospace">                                   =
           : mbedtls_ssl_list_ciphersuites();</code></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">I feel this not th=
e best design=2E Instead of keeping the current logic of setting TLS 1=2E3 =
and TLS 1=2E2 cipher with two functions calls via tls_ctx_restrict_ciphers_=
tls13 and tls_ctx_restrict_ciphers it sounds like for mbed TLS we should co=
mbine the two calls into a common one and not  try to emulate the OpenSSL l=
ogic by parsing and updating the current list=2E</p></li></ul></li><li styl=
e=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/openvpn/test_ssl=2Ec:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2477/comment/6fb9d6bc_74ded024?usp=3Demail">=
Patch Set #1, Line 59:</a> <code style=3D"font-family:monospace,monospace">=
#endif</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-w=
rap: break-word;">That should not be necessary=2E Why do we need that inclu=
de here?</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"=
margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2477/comment/c4945877_8c40ecac?usp=3Demail">Patch Set #1, Line 351:</a> <co=
de style=3D"font-family:monospace,monospace">    if (has_tls13)</code></p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
I don&#39;t think this is the best behaviour and is also a bit suprising th=
at this happens=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail">change 2477</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I738088e6=
f36e8d0aa455a10f44e9957b1cbee527 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2477 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Nexory &lt;NexoryOSS@gm=
ail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri,=
 25 Dec 2026 13:49:44 +0000 </div>
<div style=3D"display:none"> Gerrit-HasC=
omments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </d=
iv>

</body></html>
--HJQd3P9dF4E=--


--===============3569716372640786197==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3569716372640786197==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3569716372640786197==--

