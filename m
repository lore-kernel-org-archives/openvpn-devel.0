Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8674F606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HlTOwDWC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LtG10B96;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h0TDwWTP;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BdnjmcnW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dftetaXNRgo5onK815hWdGWo1LSEeht90nqT4N8HW2k=; b=HlTOwDWC8mjJaB4QXKVYSoNNZB
	d7eqUS04aD+ZFLqjhfUKOmoWBoCG13rRG/bRXLBnRlgASW1kiXgzJGmfJgzJ5ma+jY+JZLpnkGVmC
	6f6UwMfKBwolbjNiU46dJ/+KsolgzmTAnq3nEgQ5WR0zqHdv85AD7sPJFt70sPsJGUk4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiu7v-000000001Ca-2MOl;
	Wed, 30 Dec 2026 13:54:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiu7u-000000001CT-3fIf
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:54:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6niDYnmGbcWqAD3NMHmRYPn1Gecejx92mXSpzRc7wnA=; b=LtG10B96HjBVSaLXnOxCRcqgEO
 XoZh6iCyuewrZ2Uj01OcBRcgQFjssg9JMS+TiSDtkeGhpXJ5bK+oQzEb+E24NqJMFtf9ow6sN4+hQ
 KqThbLhCzEQGF/uc3vBh7HcC2+FXTuBIznBlxA+DZ8ChF3+nFIsemh3yG4lbzYSTVvPc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6niDYnmGbcWqAD3NMHmRYPn1Gecejx92mXSpzRc7wnA=; b=h0TDwWTPXEwRTxrVLpxtT/wH8v
 TlfUEavxarmE5X1dwIg8ILdgPQzEqm+CjMnYtdLtcRKz/B+3T4wTKOr+jQVqvxxegML1Ym9iFER7Y
 0Mi4RJrTp2tQjIQBpRDvMLEAy9ci65QgPkw9rIlcBX346Aqijs/6Dpceyq/MpTwYBmkU=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiu7t-000000003H0-2R9g for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:54:02 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso4405255f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 05:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798638835; x=1799243635; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6niDYnmGbcWqAD3NMHmRYPn1Gecejx92mXSpzRc7wnA=;
 b=BdnjmcnWF7qa/DpixF3DTLjWqQBu3lS2BFXTTcPssJ/IzuhjgEJIM1Qqc58Co63nek
 gDZPby6SwkiIFdY8HAGN4qflORPIy1MKVAAZXwWDPFNy44uF/ErhbrO/T01U73HXoxQG
 5BUxDnd7ttHSBRzoRIjTvzRtLIyzt3s1xFJQxwwnYI1XmBARM3b5X9jDtjaaoZwF+h3B
 xKhP5GY8lSiTLcoFcZanPHBDy09Gt+wAHPnIW3+m1VZPItoMOwDrTROkZPicKKPl/RzV
 iOZ+E80av6UTkPd/BY1DF8R3rn0uuqCkzbNbtie3L4dfGL8btEa7DTa74AdYyyG5pG3C
 rwUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798638835; x=1799243635;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6niDYnmGbcWqAD3NMHmRYPn1Gecejx92mXSpzRc7wnA=;
 b=htTcBXmorv96pqMd8GChKBn8ZA06e+zFpipTxeg/bdBnYFGa3JPE1L+pUfCkE2Dlro
 3/A7EO7uh+X5f8sExCLsjFYZWsB59N+b/vVZKWHD5dDrhC/O+1Is2Z4bPuDhwNsjVH8J
 BP/ONl/hoF8v2eGdTYf3SXENecIBy33L0sFaZwc/QbPENzmpLytf1RBMSYau18xojEzf
 DKHBmib3GzQzi5qRTZBXgHtgCddte9lN7K9wv6D3+hSvkhFTotaG2RuWlNVbRXwGYGk+
 6k/oyIjLWsfvY22unSd9wcDFfsXAOc+F2I4a+ndspEticiX/zyjRvrwuaacewBf51FrW
 nHvQ==
X-Gm-Message-State: AB4q+uEjlVQA/dJA7xHOrC0QciaNx7g+NJmh4BRIcIdq5bWJ9FgsFJsJ
 JAI277RL+WnPTtkDNHSvRdAxbHJ5MG/UbpQ7dbA4CBtVEYbD58yZ+O+CEFFJpcPNwPy1c3sXM8u
 CKDJ3MEpdvemUZucjBfvwu3bnRTSb3gRvNqY5afdDFT3TOjBJMUrtQL6Jd5O5QpFLUstbs/c4T/
 O9ccVljw==
X-Gm-Gg: AZFdTZdoTTcD/jEIFufJn+GlUVl1IY7NAXmzdPCMRHkVQOQVLGLsOb8pXWjqrNpM1Cv
 ALFjNCQsTP6+u9WbW/R7FLMiV/vF8clAIDAQ3SQOXZZbwcYH5E8Nvnj8OMinUrm4D7PW3v8I3ea
 8pmQh5aUuK5u9+gPwiEWHr71UUhGnjxzH/31O0o3q02Ofjt0zfYJkTYCJFLsefzy3Y+dUjIbcvv
 gAlDUhjJ5GiLhG1fzzSE7mBxFXMV9VCUYob8OJ3GDahwABYKmLuB4h5qZGnM/L7OnkAUtqINxld
 J2+7C6oPLIYJhef0SzoCigi/2hPh/OElRKUtEv22jA+aLQbvl+jYLqVQd2e9+skxGPbTIvZ+KBH
 wo9hkLxqvfN1P2KxfH5oR82I8liRYjyETtrpH0WvLUlEQt6y20l3mWhW4wMl0HsSpv5zA0Sn2IM
 BpKW/E82axSBEjU4jRwgLkdGQImTn3TazOGQLshYygRa+N7kpbZEF17GpqygbBVmHj5TNZYFSyy
 8gTAsuJFtJEhOGK8eqeZFPWGedM3BMbKmH7RcMXU4Pd9ChCnXK4IHfNwno4+H7QUvwqdT95zi1u
 1PFAR4RPBbX58ceZYFEIwSe5xoQ6wISdK9nzKkIsfp2soi7aR3OhG4M1pIRYvDCe+eBP6NJkHk0
 k5FwHfjwvLkJxlySitCWLqsGV7lK7ekEjZuo0+MaxWLNa7V5Fh8usgosIBV7AYpmnqGmvT6atFN
 QxC/+RSrlj/oj2U1DIo7DiP/ULEhKuWyZujHP7PQ==
X-Received: by 2002:a05:6000:2b85:b0:4ef:e29:396e with SMTP id
 ffacd0b85a97d-4effb7a6a97mr25333281f8f.6.1798638834749; 
 Wed, 30 Dec 2026 05:53:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f17bf8cbf0sm5097890f8f.57.2026.12.30.05.53.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:53:54 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 13:53:53 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
X-Gerrit-Change-Number: 2501
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2501?usp=email>
X-Gerrit-Commit: 1111d8555ef5d4e608f105ed6a61d0f9c5e987a4
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 13:53:53 +0000
In-Reply-To: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
References: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTAxNjE2MDAwLkljYTM0ZDlkOTIxMzYwYWY4ZWE3YzIwYzI5OWQ2OGFhYjQ1NWUwZDA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <db549c7be06bdca03aea3ebd94a73afa9edb87a6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiu7t-000000003H0-2R9g
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Align --tls-groups
 behaviour of other TLS backends with OpenSSL 3.5.0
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2730247491335856457=="
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2730247491335856457==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="YDp8doVb4T4="; charset=UTF-8

--YDp8doVb4T4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Arne Schwabe=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail )

Change subject=
: Align --tls-groups behaviour of other TLS backends with OpenSSL 3=2E5=2E0=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 3: Code-Review-1

(9 comments)

Commit Message:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2501/comment/1e294ee9_2861dd53?usp=3Demail :
PS3, Line 1=
1: OpenSSL 3=2E5=2E0=2E Also ignore * as keyshare indicate for improved
Typ=
o, should be "keyshare indicator"=2E


https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2501/comment/54a624c6_0c6f244d?usp=3Demail :
PS3, Line 14: Change-Id=
: Ica34d9d921360af8ea7c20c299d68aab455e0d04
The commit message is missing a=
 Signed-off-by=2E


File Changes=2Emd:

https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2501/comment/d4c7a1c0_1c167e2b?usp=3Demail :
PS3, Line 61:      
Tr=
ailing whitespace=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comm=
ent/f362fd7d_080d242d?usp=3Demail :
PS3, Line 62:   Previously only on Open=
SSL 3=2E0+, unknown groups caused OpenVPN to 
Trailing whitespace=2E


http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/8e5b7027_6fc149d3?usp=
=3Demail :
PS3, Line 63:   error out=2E Now all TLS backend will use that b=
ehaviour=2E Additionally,
Typo" all TLS backends"=2E


File doc/man-section=
s/tls-options=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comme=
nt/b04f9822_8c9d4752?usp=3Demail :
PS3, Line 413:     OpenSSL supports the =
? prefix since 3=2E4 and the * prefix since 3=2E5=2E
`?` is actually suppor=
ted since OpenSSL 3=2E3=2E0:

https://github=2Ecom/openssl/openssl/blob/ope=
nssl-3=2E3/CHANGES=2Emd#changes-between-32-and-330-9-apr-2024


File src/op=
envpn/ssl_mbedtls=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/com=
ment/a3a97908_a6846f5b?usp=3Demail :
PS3, Line 338:     ALLOC_ARRAY_CLEAR(c=
tx->groups, uint16_t, groups_count + 1)
This is always allocated (unconditi=
onally), so the added test now leaks memory because it calls this function =
several times=2E

Not sure if this signal a pre-existing design issue=2E Ma=
ybe we want to first free it (if found to be allocated), then allocate it, =
here?


File tests/unit_tests/openvpn/test_ssl=2Ec:

https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2501/comment/29bcc50b_25ab7518?usp=3Demail :
PS3, Line=
 1157: #if !(defined(OPENSSL_VERSION) && OPENSSL_VERSION_NUMBER < 0x3040000=
0L && OPENSSL_VERSION_NUMBER >=3D 0x30000000L)
The test here can be `0x3030=
0000L` and the comment changed to "3=2E3=2E0+"=2E


https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2501/comment/7b4ff948_5df8f0e0?usp=3Demail :
PS3, Line =
1157: #if !(defined(OPENSSL_VERSION) && OPENSSL_VERSION_NUMBER < 0x30400000=
L && OPENSSL_VERSION_NUMBER >=3D 0x30000000L)
This fails with wolfSSL (AFAI=
CT neither `?` nor `*` are supported)=2E It also reports an ` OPENSSL_VERSI=
ON_NUMBER` below 3=2E0 so this code applies to it=2E

```
[ RUN      ] test=
_set_tls_groups
FATAL ERROR:Failed to set allowed TLS group list: secp384r1=
:?nonvalid
[  ERROR   ] --- ASSERT: FATAL ERROR
[   LINE   ] --- =2E=2E=2E/=
tests/unit_tests/openvpn/mock_msg=2Ec:102: error: Failure!
[  FAILED  ] tes=
t_set_tls_groups
[=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D] ssl tests: 29 test(s) run=
=2E
[  PASSED  ] 26 test(s)=2E
[  FAILED  ] ssl tests: 1 test(s), listed be=
low:
[  FAILED  ] test_set_tls_groups
 1 FAILED TEST(S)
exit 1
```



-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica34d9d921360af8ea7c20c2=
99d68aab455e0d04
Gerrit-Change-Number: 2501
Gerrit-PatchSet: 3
Gerrit-Owner=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <=
gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Atte=
ntion: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 30 =
Dec 2026 13:53:53 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--YDp8doVb4T4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Arne Schwabe=2E</p><p>Patch set=
 3:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail">View Cha=
nge</a></p><p>9 comments:</p><ul style=3D"list-style: none; padding: 0;"><l=
i style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2501/comment/1e294ee9_2861dd53?usp=3Demail">Patch Set #3, Line 11:=
</a> <code style=3D"font-family:monospace,monospace">OpenSSL 3=2E5=2E0=2E A=
lso ignore * as keyshare indicate for improved</code></p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">Typo, should be &=
quot;keyshare indicator&quot;=2E</p></li><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2501/comment/54a624c6_0c6f244d?usp=3Demail">Patch S=
et #3, Line 14:</a> <code style=3D"font-family:monospace,monospace">Change-=
Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04</code></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">The commit message=
 is missing a Signed-off-by=2E</p></li></ul></li><li style=3D"margin: 0; pa=
dding: 0;"><p>File Changes=2Emd:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment=
/d4c7a1c0_1c167e2b?usp=3Demail">Patch Set #3, Line 61:</a> <code style=3D"f=
ont-family:monospace,monospace">     </code></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Trailing whitespace=2E</=
p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comme=
nt/f362fd7d_080d242d?usp=3Demail">Patch Set #3, Line 62:</a> <code style=3D=
"font-family:monospace,monospace">  Previously only on OpenSSL 3=2E0+, unkn=
own groups caused OpenVPN to </code></p><p class=3D"blocks" style=3D"white-=
space: pre-wrap; word-wrap: break-word;">Trailing whitespace=2E</p></li><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/8e5b702=
7_6fc149d3?usp=3Demail">Patch Set #3, Line 63:</a> <code style=3D"font-fami=
ly:monospace,monospace">  error out=2E Now all TLS backend will use that be=
haviour=2E Additionally,</code></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Typo&quot; all TLS backends&quot;=2E</p=
></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File doc/man-sectio=
ns/tls-options=2Erst:</p><ul style=3D"list-style: none; padding: 0;"><li st=
yle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/comment/b04f9822_8=
c9d4752?usp=3Demail">Patch Set #3, Line 413:</a> <code style=3D"font-family=
:monospace,monospace">    OpenSSL supports the ? prefix since 3=2E4 and the=
 * prefix since 3=2E5=2E</code></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">`?` is actually supported since OpenSSL=
 3=2E3=2E0:</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">https://github=2Ecom/openssl/openssl/blob/openssl-3=2E3/CHA=
NGES=2Emd#changes-between-32-and-330-9-apr-2024</p></li></ul></li><li style=
=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_mbedtls=2Ec:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2501/comment/a3a97908_a6846f5b?usp=3Demail">Patch Set #=
3, Line 338:</a> <code style=3D"font-family:monospace,monospace">    ALLOC_=
ARRAY_CLEAR(ctx-&gt;groups, uint16_t, groups_count + 1)</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">This is=
 always allocated (unconditionally), so the added test now leaks memory bec=
ause it calls this function several times=2E</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Not sure if this signal =
a pre-existing design issue=2E Maybe we want to first free it (if found to =
be allocated), then allocate it, here?</p></li></ul></li><li style=3D"margi=
n: 0; padding: 0;"><p>File tests/unit_tests/openvpn/test_ssl=2Ec:</p><ul st=
yle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2501/comment/29bcc50b_25ab7518?usp=3Demail">Patch Set =
#3, Line 1157:</a> <code style=3D"font-family:monospace,monospace">#if !(de=
fined(OPENSSL_VERSION) &amp;&amp; OPENSSL_VERSION_NUMBER &lt; 0x30400000L &=
amp;&amp; OPENSSL_VERSION_NUMBER &gt;=3D 0x30000000L)</code></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">The test h=
ere can be `0x30300000L` and the comment changed to &quot;3=2E3=2E0+&quot;=
=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501/=
comment/7b4ff948_5df8f0e0?usp=3Demail">Patch Set #3, Line 1157:</a> <code s=
tyle=3D"font-family:monospace,monospace">#if !(defined(OPENSSL_VERSION) &am=
p;&amp; OPENSSL_VERSION_NUMBER &lt; 0x30400000L &amp;&amp; OPENSSL_VERSION_=
NUMBER &gt;=3D 0x30000000L)</code></p><p class=3D"blocks" style=3D"white-sp=
ace: pre-wrap; word-wrap: break-word;">This fails with wolfSSL (AFAICT neit=
her `?` nor `*` are supported)=2E It also reports an ` OPENSSL_VERSION_NUMB=
ER` below 3=2E0 so this code applies to it=2E</p><pre class=3D"blocks" styl=
e=3D"font-family: monospace,monospace; white-space: pre-wrap;">```<br>[ RUN=
      ] test_set_tls_groups<br>FATAL ERROR:Failed to set allowed TLS group =
list: secp384r1:?nonvalid<br>[  ERROR   ] --- ASSERT: FATAL ERROR<br>[   LI=
NE   ] --- =2E=2E=2E/tests/unit_tests/openvpn/mock_msg=2Ec:102: error: Fail=
ure!<br>[  FAILED  ] test_set_tls_groups<br>[=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
] ssl tests: 29 test(s) run=2E<br>[  PASSED  ] 26 test(s)=2E<br>[  FAILED  =
] ssl tests: 1 test(s), listed below:<br>[  FAILED  ] test_set_tls_groups<b=
r> 1 FAILED TEST(S)<br>exit 1<br>```</pre></li></ul></li></ul><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail=
">change 2501</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
501?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2501 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &l=
t;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Co=
mment-Date: Wed, 30 Dec 2026 13:53:53 +0000 </div>
<div style=3D"display:no=
ne"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: Yes </div>

</body></html>
--YDp8doVb4T4=--


--===============2730247491335856457==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2730247491335856457==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2730247491335856457==--

