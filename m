Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC037606A320
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=k9H2zhKX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bs9PH7pH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jP1WYf7j;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CJmyUqzb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J+wh1qds4IUXGeiWlLwrxMquZcKx3Atk20NI21VJFLk=; b=k9H2zhKXqiRB/GJ7HCIktgOEmC
	X1PLOY3X562ljHsdZveNi2dCS/OIv3YrzNVP5hBCJ397i1cfo1F92HCddts2RoC3IueCKJfdSFWWD
	Zv+yt+pdWbO3E0mN7bS+e7CWbzLOcU2/b11An8KlFgsjFRLoNd6+aOxtZCF900i2CzF4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYMts-000000003go-0cOj;
	Tue, 01 Dec 2026 12:24:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYMtj-000000003g3-2mOA
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 12:23:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ueSNL4Ju1ZIwtk2rD3LI3xWgiAuAHJEzEbEDHJH6lD0=; b=bs9PH7pHejF0stMhfdUKtEgR8c
 xlWsflKXe/PCF9BwGzz8Z9K3x1O4yerU2uWsTTFIczOFwY7EbBXhMigMQ6Seh3gHqLsmGDTcC2sqJ
 2N0IA6R8kZtcJ0D0Y7HKJ9WyPx4bWkh5IY/6Gv8/0Evn1FoZsBiJIR0sGubNOxliIsi8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ueSNL4Ju1ZIwtk2rD3LI3xWgiAuAHJEzEbEDHJH6lD0=; b=jP1WYf7jj+m64AhcmnEQjI6lt1
 ydIZ7mOU71bfFHg9o7PbkJZHCuTi4+b84rda37tRH9LnY8wllNPCO+63qp/G59NToefddFlWowoIg
 SD0ePjeVwUo/3sy7pS9k5QLik+LjJgrlMdDWqhnpfwoswDVNJAgKF+TxCUuPghaH67WQ=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYMth-000000002Tt-3HMj for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 12:23:51 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so120599835e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 04:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796127823; x=1796732623; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ueSNL4Ju1ZIwtk2rD3LI3xWgiAuAHJEzEbEDHJH6lD0=;
 b=CJmyUqzbsnkafPvYdO04VNuNZWVwOJpOtf3s4/S8mF9xenz5+VY+RjVVzyFeb5ARJ5
 qiG7UxeV5kYAxY9EzVpBUdnge6oh1RTxAh2wCBKbCdqHHFikMSutJV4PORg986WK7KcW
 2TkA5wbaZHagJ069/UsM3j6zC3HO883kEikN20NtENnYmd2A+tOGpmfC1F+e+5jerMmJ
 J95alHKEBliucQ/KF6SXKiCQNW7GWUOIqgATqSiS0Fmcsf8gjqe1iFblUOMIU+wswavY
 dn4ND5TYLa3fcX08I+aYT0dr/WQh2099aowY7yZUdcLxIX5F/EY6rPp1jkH8HjYqH5UU
 iqVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127823; x=1796732623;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ueSNL4Ju1ZIwtk2rD3LI3xWgiAuAHJEzEbEDHJH6lD0=;
 b=TqUOR1MkpfYzMPp9+H5ppLJW+c+Kbboj/VXEwso5C15WgwcRpMTc+AsLEVLccsai5f
 fBdTBlq8/ylSRp52ratbPLwrq1dadwdTwEqlEcr+7272De74Xwt9vyUs0TLUxFkUAyLO
 +7yKqnn579Afjh2koH4P7Tb6y+IXCTPZUYerARJykty+YrFQPYtVSNXIPHWPO6Y4FbLF
 prPULUBRz5sOWUkYIuUlYiujKGv6IjyuZW/M6zK1QdZeJLIzIxJShZ+tKsb2JzXy59oH
 U/7pe0FoJau52ofNFn71M6vffn6W+L7G0zBRAqK+f3PM1hnYOX8n/+WE2PYaEphUGbPg
 FMoA==
X-Forwarded-Encrypted: i=1;
 AL+hErGHcgyEYema8qHlmRlGaQCgrh6XUYQPVQXpFvOGyx8bvRm6qtHJCHbzNqvZoKRAF2YYXoMDtQ70ssIxDDBm@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/pajq361/5/A4owTiig8Aff6sBYAvuMznDXPLvO4KzyVtaQvOv
 kcGt858fn1unZqHNwc8uDsqNdcrzPd/8apuf+T6qjNgrP8Je67c4tkSy7yp4XRjCSUGDycFHTZR
 XO0MNfioLzp/BDq1Wf3Vid4GdbrX25POAd7uInojGA8WppGHDGmC+z3rNCr+txmnOcDybxmBKft
 y6A9+Cgg==
X-Gm-Gg: AZFdTZfuFZd/Uyn3l83NNGtRin5kmoGsH/eVn9CGIWNPmh+SQLG+6Z8t9S1nwbxsaoL
 3NYhe/TRoPcKx0/j6Bs4sbD9nDDummhDmMu34eHLzHCgvwHuhChhWpIRH6UG6sDYghgvknQc9CX
 hwCIBgTSI0YEfaY8vDJnpwj4cMQrjNodUK9ZaS48vC/N2xtlAW0X3LifZQFizfs1A5BwFpHBZRe
 X3T6mqQQTxJR6+dSFMBGInACQdPuP/XP/yd1H8UNjGpkBe6AMrj9SE97o2XpVgkuh+WxVthIR5P
 6YecGziYEsQiIm/LQ05HeLICfr70y7wWJvCkZYtDJL1aQIHSBSVJVki6nLgA/aJ4XFhDu6HqZMl
 H4OzAie/lwcIdnITdRRuOopoE82yzPVzPe8a2pwpE3fbySFInIanmL69n68WksJOEgP2yNxUSZT
 VghwpQlPbXCw4nlPxXB9G9+KQzJm3eP8Uhjm68SSVaK92OBw1iUvmcU6LYGd6C5iraN9jwK2i9v
 60tjPm0tfTPCVmVl1+zvMN432QEqN6AFnFrpO8LNODhmweiT51rFg4ryKj13b31reDTqjQcp1NT
 0vdFaegG+RO6IRcGABe377JETDNyeGXRvYat6960GiBnhV1Va0wd6riW9Eef+XCR6vwTBWPr6cg
 ZeImV/BIV+a71pyZZOhgYov02+oP64WojuB1z3K8RZpEUpXaKuLUD5qyEK+omzEqqXtBglK7MDZ
 8mlkhJ8EQBXd/DNg==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id
 5b1f17b1804b1-4bb888097a2mr892066645e9.5.1796127822910; 
 Tue, 01 Dec 2026 04:23:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fec7sm67323984f8f.26.2026.12.01.04.23.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 04:23:42 -0800 (PST)
X-Google-Original-From: "Name of user not set (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 12:23:40 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22
X-Gerrit-Change-Number: 1860
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1860?usp=email>
X-Gerrit-Commit: 7f025ccb993f974b4c2c82efd5fd1253f4a957b9
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 12:23:40 +0000
In-Reply-To: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
References: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzQ1NDE2MDAwLkllMjAyODk3MzdkNTAyYTI1ZWVkYzYwNjc3ZDNjMzUwZGRjM2IzYzIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <77afd1362a0f9e753a1e27fa8177d248e9e845e1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYMth-000000002Tt-3HMj
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add python scripts
 that demonstrate using the dpc1 ACC protocol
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
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Name of user not set \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1468754296241028773=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1468754296241028773==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="eb8XSkyZBRQ="; charset=UTF-8

--eb8XSkyZBRQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Name of u=
ser not set #1000061 has posted comments on this change by Arne Schwabe=2E =
( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail )

Change sub=
ject: Add python scripts that demonstrate using the dpc1 ACC protocol
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 9:

(=
3 comments)

File sample/management/acc_dpc1_client_demo=2Epy:

https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/aa9f9f50_e07a9539?usp=3Demail =
:
PS4, Line 86:                 "ver": "1=2E0",
> They are not really neede=
d by Connexa=2E It works fine without them=2E
In my lab Connect 3=2E10 alwa=
ys echoed correlation_id and included timestamp in the response (and reject=
s a request without them), so I'd keep both in the demo client and have the=
 server send a uuid4() per request and ignore responses with a different co=
rrelation_id=2E


File sample/management/acc_dpc1_server_demo=2Epy:

https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/0e96d268_16cc335b?usp=3De=
mail :
PS4, Line 68:         dpc_response =3D msg["dpc_response"]
> I never=
 understood why we need the correlation id in the first place=2E [=E2=80=A6=
]
Done


File sample/management/acc_dpc1_server_demo=2Epy:

https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/80929c5c_a8713252?usp=3Demail :
P=
S9, Line 81:         if kid =3D=3D client=2Epending_dpc_kid:
This also acce=
pts a response that contains only errors (Connect sends that for an invalid=
 request), so maybe deny when errors is non-empty or the requested sections=
 are missing?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1860?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie2=
0289737d502a25eedc60677d3c350ddc3b3c22
Gerrit-Change-Number: 1860
Gerrit-Pa=
tchSet: 9
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC=
: Name of user not set #1000061
Gerrit-CC: Ralf Lici <ralf@mandelbit=2Ecom>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 01 Dec 2026 12:23:40=
 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: N=
ame of user not set #1000061
Comment-In-Reply-To: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>

--eb8XSkyZBRQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Name of user not s=
et #1000061 has posted comments on this change by Arne Schwabe=2E</p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail">View C=
hange</a></p><p>3 comments:</p><ul style=3D"list-style: none; padding: 0;">=
<li style=3D"margin: 0; padding: 0;"><p>File sample/management/acc_dpc1_cli=
ent_demo=2Epy:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"=
margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/aa9f9f50_e07a95=
39?usp=3Demail">Patch Set #4, Line 86:</a> <code style=3D"font-family:monos=
pace,monospace">                &quot;ver&quot;: &quot;1=2E0&quot;,</code><=
/p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pad=
ding: 0 10px;">They are not really needed by Connexa=2E It works fine witho=
ut them=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">In my lab Connect 3=2E10 always echoed correlat=
ion_id and included timestamp in the response (and rejects a request withou=
t them), so I&#39;d keep both in the demo client and have the server send a=
 uuid4() per request and ignore responses with a different correlation_id=
=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File sample/m=
anagement/acc_dpc1_server_demo=2Epy:</p><ul style=3D"list-style: none; padd=
ing: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-b=
ottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860/com=
ment/0e96d268_16cc335b?usp=3Demail">Patch Set #4, Line 68:</a> <code style=
=3D"font-family:monospace,monospace">        dpc_response =3D msg[&quot;dpc=
_response&quot;]</code></p><p><blockquote style=3D"border-left: 1px solid #=
aaa; margin: 10px 0; padding: 0 10px;">I never understood why we need the c=
orrelation id in the first place=2E [=E2=80=A6]</blockquote></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></=
li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File sample/management=
/acc_dpc1_server_demo=2Epy:</p><ul style=3D"list-style: none; padding: 0;">=
<li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4p=
x;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/8092=
9c5c_a8713252?usp=3Demail">Patch Set #9, Line 81:</a> <code style=3D"font-f=
amily:monospace,monospace">        if kid =3D=3D client=2Epending_dpc_kid:<=
/code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">This also accepts a response that contains only errors (Connect =
sends that for an invalid request), so maybe deny when errors is non-empty =
or the requested sections are missing?</p></li></ul></li></ul><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail=
">change 1860</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
860?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 1860 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 9 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: Name of user not set #1000061 </div>
<div style=3D"display:n=
one"> Gerrit-CC: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf=
 Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Tue, 01 Dec 2026 12:23:40 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:no=
ne"> Comment-In-Reply-To: Name of user not set #1000061 </div>
<div style=
=3D"display:none"> Comment-In-Reply-To: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>

</body></html>
--eb8XSkyZBRQ=--


--===============1468754296241028773==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1468754296241028773==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1468754296241028773==--

