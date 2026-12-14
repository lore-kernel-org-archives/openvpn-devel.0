Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83163606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=knAf47Q4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aIRuk3/Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G07Y3akq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LOgYt4vp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kDhudeVbqcqKrAHYRocNiEW9dvYLvz5b2xsOI+WfHKs=; b=knAf47Q4UqSZ3Cfb4IgSTvBD5A
	NdSM7scIKWIwvOb1H9ZM24+QIRuo4h8UvOGirbePF44n+SmESp/MQKrFjBv/zf+/+rP6VfHICh5XU
	qB0T+qFAwqDDvNCcu+UeMirUXgF+jzFl/IAF9WftItcXI+KlgXI3w5UbJAGZMej+2gOU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8pb-000000000ZC-2VNT;
	Mon, 14 Dec 2026 16:23:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8pa-000000000Z5-2RWB
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:23:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EaBYarKgkiKQcxX9CpzdVe6yhtx4tUU7PeYfjkbd8mA=; b=aIRuk3/ZIYQIT5W7PJGL0/Bzbg
 jgu18Q9ZljtGvsKf67MeQELD50Y8tcJmXujYUmH4AV1ai/WZghQJKilrMavpUnpyB4cswy/2to0N0
 6eBpiPc9tvNY1OJPnGlRYmZvduwpUPYelD7gA47SBb4AdkPGMJhT8rE/LtO68DqbEN4E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EaBYarKgkiKQcxX9CpzdVe6yhtx4tUU7PeYfjkbd8mA=; b=G07Y3akqBmid4MvhxinRQlJppD
 JqO9HJlVRtbLbkM7u6OEwWqa5jWv3Z34PAekC53bMRgr46VfBUC30xla7b0a3QU+2ysJxOMFDHs0C
 2sfjz4Q7pBh8z8Ce9TJ1s9XzvyxZgkHsim0CPM7J3oubyJgETV7tcvqOM5T1Onu4TPSI=;
Received: from mail-ed1-f42.google.com ([209.85.208.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8pZ-000000000Vu-0SqH for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:23:18 +0000
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1f1so3209219a12.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797265390; x=1797870190; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EaBYarKgkiKQcxX9CpzdVe6yhtx4tUU7PeYfjkbd8mA=;
 b=LOgYt4vps8Jx7HBDXulvBrNk3fRl9xO7x8MDdbNfOpWvIHFp/k4XDGCdJmqg3sId4w
 sXdo32UUxEPfDR1mgKHJlK3BePtp2FYCQyW9L0J4LjPrK6Sn94BSXZfTsJjdSyV856Qg
 VkipNhZLS03ISKYOdWCdDUgfkr3WXs2xKa00Pf43XdB+5zyS+dLaSJ4lKVOEJLNruTPt
 OJDtyN6nu5UhVoEsVZiuOrOky41vYT4Ii3p4haRL0Ztvbk8b6xcQhYFWxK4/mADVFk00
 i8iK6WT0/GvmkzYCUaEzsFlfR3jbFyCr0vmHsJrm3ORiC/NyNPGu443qbu4A9311v3YK
 UX9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265390; x=1797870190;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EaBYarKgkiKQcxX9CpzdVe6yhtx4tUU7PeYfjkbd8mA=;
 b=USRQdrx5WNtIXyrXXhQ+yqXyYbpPKtNYRjNtkhbyl5EZCycl9+a/58U1tXR7DgWaKm
 d+PYJSHLL/Prpd157B/CN9bUjJ5OlrgunZpYGs2GMzcPUEGcOjnsUSvXVBN1iGl9rAIb
 ETr+zv8CtEfaawNKjO8qnRX9DU5PX5LOU8MGotthae1+cIT/zlwmEObd1ZcIj5dvfIuL
 /4KQNJS6/oJAhoX796UXWwprwn3mwwk1d9vRCWCe1jdKqaACfsqBQOJCYoVFZwY6Yvnl
 4oGF6C5M1eZ/zmGjt1cD85kXSMpOynAK+oDE9iKmhbVgGJ1FlfAFUmRT4tfyD0RndGjX
 7cpA==
X-Forwarded-Encrypted: i=1;
 AL+hErEiL+j9/0DjYadaIYxz0tWhrPJeX3wJmVF58M/rRbMFD6355PTynLNLOI5qL5o6mxNm5/r0FSrizNTL80zD@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGEuDhqm1fCLiOh40Vv5AP98WnEaDCZ2vDanGfTBA3pdV/G67H+
 okrLMxDc2M7OHuFD70s+4nNJvgwitfi9XAXP7nQGLz9/zASXr1aue6DoFvi6hy7nG/sS0K+MOVd
 /sKEI4IzdLxwGeldBr7HDLKi+Nem1d9kC+KJ0KRvz9L/vZac4GPWl7x0LKD9Yxxl797KqaIPsex
 G53/68ng==
X-Gm-Gg: AZFdTZfladUyEWy/xoabXgQueZmBZft7b9r3+zu9y9qJiXaq6jkubEc4iKEUD+fgG04
 CAVrqYru0Ql7rFW/xpfC8/iTgu2v/x6eykI/QNJ9Gzt0jh41F7WdYa84Z7dSIVBlLIBAI2guGrX
 7vWTmVXXYBnQ50R9ZXlFl8JM+I7fZkYZzMLU/G03HG70/yvLfHl2FW68hw+cpGh3FEYZzmHK40+
 XaLAnTmymTr6UY9iy/mlzJRyOHn9nWVglICCzBRvbqtqZ7dQERkOOlayBOqBwel9wm2vQqYWJHv
 0mEglDJ2gwlo8gzZygIL+Push088qZQQklYt9HElGmwsGVGRXCh1m2Zy+zwFMFlMlRZLEX9cNQh
 QsAdpBKgrehxLLsoXIvI7qBXCcHUnTqtCTICLx7OMt+qtp6ixfBJ+NEM51QMnR6k1diRzyn3trE
 EE7LBDGAQWO9n8CSs8UMmUSNUUk3UdyR6tqO4/dfLdt095qc3EppqvIxXFZBJp0Yx+0QdVVw8fU
 rFgY9r4F3NJSkma0HOwwyFpGsVExk8sWvLcuz/TRNMeVYW0wl8k/LYQZmBdFdpXwwiELoJdvqi7
 +naahIpSF1X0iEUf76XHH/uaOlxsNCJVnkfzFs04PkSXoTVUHK71lTYAZqZYa8OcJwGUPDWN1Fa
 nCCF5RcbcsC8zUT0YJi+YHXZwJ9OPYRq8V4j/Fo8FjgVQoWpIRs9Lh5SBepNdT7o6jESEwG1sE5
 ZV07J37X0W0BJ6WgmGp16S6zF4cOWHn20vuvHuJA==
X-Received: by 2002:a05:6402:5009:b0:6ba:4bf3:4a2 with SMTP id
 4fb4d7f45d1cf-6c3c58fad27mr3439326a12.17.1797265390175; 
 Mon, 14 Dec 2026 08:23:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e646d48d00sm11106092f8f.0.2026.12.14.08.23.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:23:09 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:23:08 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
X-Gerrit-Change-Number: 2145
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2145?usp=email>
X-Gerrit-Commit: c855f434b264790d710f97b6ddfb1653f9072b30
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:23:08 +0000
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzOTU3OTA5MDAwLkk3NmNkNDI0YjM0ZTkxZjA3YTZkMTg3YjIzYTI1OGQ5ZGNiZjdlZDBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4fc523d2b3cbf1dcb4c1f840d91a588ced6b89b5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8pZ-000000000Vu-0SqH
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7093820476459079735=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7093820476459079735==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="INgkVdDADj0="; charset=UTF-8

--INgkVdDADj0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail )

Cha=
nge subject: ssl_verify: share fingerprint and x509 env helpers between bac=
kends
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 5: Code-Review-1

(4 comments)

File src/openvpn/ssl_verify=2Ec:

https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/8e5a77ca_7d14e981?usp=3D=
email :
PS5, Line 62:     char *name_expand =3D (char *)malloc(name_expand_=
size);
Nit: cast not required here


File src/openvpn/ssl_verify_mbedtls=2E=
c:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/88b2be63_a8db8c=
2c?usp=3Demail :
PS5, Line 717:             const bool sha1 =3D strcmp(xt->=
name, "SHA1") =3D=3D 0;
Nit: Maybe use `is_sha1` or similar to make clear t=
hat this is a bool?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comme=
nt/a228b77e_286b94cb?usp=3Demail :
PS5, Line 724:                     forma=
t_hex_ex(BPTR(&cert_hash), BLEN(&cert_hash), 0, 1 | FHE_CAPS, ":", &gc);
Pl=
ease use BLENZ=2E One sign-conversion warning less


File src/openvpn/ssl_v=
erify_openssl=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment=
/aad48998_b7010ce0?usp=3Demail :
PS5, Line 531:                         for=
mat_hex_ex(BPTR(&fp_buf), BLEN(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
Please=
 use BLENZ=2E One sign-conversion warning less



-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
Ger=
rit-Change-Number: 2145
Gerrit-PatchSet: 5
Gerrit-Owner: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 =
16:23:08 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--INgkVdDADj0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 5:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Dem=
ail">View Change</a></p><p>4 comments:</p><ul style=3D"list-style: none; pa=
dding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_ver=
ify=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin=
: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/8e5a77ca_7d14e981?usp=
=3Demail">Patch Set #5, Line 62:</a> <code style=3D"font-family:monospace,m=
onospace">    char *name_expand =3D (char *)malloc(name_expand_size);</code=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Nit: cast not required here</p></li></ul></li><li style=3D"margin: 0;=
 padding: 0;"><p>File src/openvpn/ssl_verify_mbedtls=2Ec:</p><ul style=3D"l=
ist-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"=
><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2145/comment/88b2be63_a8db8c2c?usp=3Demail">Patch Set #5, Line=
 717:</a> <code style=3D"font-family:monospace,monospace">            const=
 bool sha1 =3D strcmp(xt-&gt;name, &quot;SHA1&quot;) =3D=3D 0;</code></p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">N=
it: Maybe use `is_sha1` or similar to make clear that this is a bool?</p></=
li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/a=
228b77e_286b94cb?usp=3Demail">Patch Set #5, Line 724:</a> <code style=3D"fo=
nt-family:monospace,monospace">                    format_hex_ex(BPTR(&amp;=
cert_hash), BLEN(&amp;cert_hash), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);=
</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: b=
reak-word;">Please use BLENZ=2E One sign-conversion warning less</p></li></=
ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_verify=
_openssl=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145/comment/aad48998_b7010ce0?=
usp=3Demail">Patch Set #5, Line 531:</a> <code style=3D"font-family:monospa=
ce,monospace">                        format_hex_ex(BPTR(&amp;fp_buf), BLEN=
(&amp;fp_buf), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Please =
use BLENZ=2E One sign-conversion warning less</p></li></ul></li></ul><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=
=3Demail">change 2145</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2145?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2145 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 16:23:08 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"=
display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--INgkVdDADj0=--


--===============7093820476459079735==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7093820476459079735==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7093820476459079735==--

