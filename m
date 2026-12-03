Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D20606A32C
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PzerDGHk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LH6oIfX7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=T+jPuC2P;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=L6U1VbuZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pmfiw/Jbiq9zS10TN5tzTXI81It16PLNkI2rtsV0JaM=; b=PzerDGHkXEq5SaC6qs8Zalq0F5
	C94nOaqsSB/WAY2HDYRf1WNc8CdGRPvhcdCWI8m2Ua9KiBu2ivGxolu4RkbvoFDS1LswJkWLfzI3c
	XvXA5urzX/xcrz0vj6b4gga5pt9hScK3At+gH5E4g80ScEARCzVhVWUdW/Elbqo9o3RA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7BM-000000008Cl-32bz;
	Thu, 03 Dec 2026 13:49:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7BK-000000008CU-3zjX
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:49:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gsT8pzB7jUcsWIlM+xEiOcMxTywfGPeOvUjzP/v78/w=; b=LH6oIfX7cp7GNowT07wg8kemsG
 vpFHFtbZJygC7jLhfFVwSOFwydxZYdEusCHFfN3g5l8HjFhSjeIkfXw5K5rVJtfSvbNv8PKN0p5Y5
 gQtOI77ZO5Je5e4zKvufU2gF5pWWzN03v9Z0OH3Nkm3gAyw0Xf+8S6Nb/iMYPYuvTIoY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gsT8pzB7jUcsWIlM+xEiOcMxTywfGPeOvUjzP/v78/w=; b=T+jPuC2PAVMNSznzTQufzQnBmh
 zG/d8/0/tFbhzoC7+R+HRq12nn2+S1v/zaBZgEwZL207zvl2+DiRx8dHAu++Uq0HAaBaOsxYJqIS+
 FsBbYMfVV4CNhTeExz0kNvxYHyNbZhs+kByFZUXrVaeVV+jKRio7UZ9W8vtY0g1ItniQ=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7BK-000000008C5-0egr for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:49:06 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso12582450f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796305739; x=1796910539; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gsT8pzB7jUcsWIlM+xEiOcMxTywfGPeOvUjzP/v78/w=;
 b=L6U1VbuZ961xXW8gNFXNTPx1feX+wINOY1BkcBc1ZsXTlWbekIHEm7XpcrkPerhBy5
 uJrQ4XFcZA6sR9DgT/p0Z2EV/9sWQmQFg7KZFcTbxq/ik9ZXVULUBtSW9gHO0FjgKra4
 f39CTsf2Q8AXSMj78uOdKVXyGbsDqltYB4X5Bxopb+E2GRMnr9F3Z8JQZcFXFLYh03Q3
 Zd5RS28+7QMTWitfUCH6Xfj2xRuDco4vyvjTChNhGGP+Y7zEvO4MDQBADWOwfhNpqNlc
 B+E+PX+Xu5d1Bl686/76724Iu/wmmy1Lo+84+D2JaYwb0jR9708LZkNEUYJfltera9VF
 rAbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796305739; x=1796910539;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gsT8pzB7jUcsWIlM+xEiOcMxTywfGPeOvUjzP/v78/w=;
 b=T2IzSJ4lJGxLG78UZTdZhfEYp6VEmLLITB+BMTzN0tMmDTLsGuRDxRR68jxZWCMAY0
 yoq52afnVB2z/Ff8S9RU7rMIFYJRNC0rCydrN3eLYU5SnNbOwmYy/w3WyetobyTsDquC
 8CGYbhQqspXjC0O4MMHhiTj5uYInVVZlIwq6N9FgK36ApLQ4owQJhKTlFyZFYH+UDbLj
 HXzMxXmB4oKC3xQ9U7aytF2OhbW0e1ixHkS9Vt3VUjtRf1BcQuyJoy0uUSd9AW0fyB+R
 dNUZmWyVND1ZvaNzFMHOLLQBpzxP6Uy5zxwYnSV/LIjqWphRjWOQ/+Px5QWr2WPEHnZq
 cPSw==
X-Forwarded-Encrypted: i=1;
 AL+hErE/5nR4xlmAeAHuiJ+AgCUckexU0rKOpxDEoEYP2mo8Ywyvn3COZgEjzetIjWo4TTfeEKreMzBHfvi68spr@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+D/LW5g9ttlr6xJcodBMnJUEshL1ePkic7b49mlSeJ+Qv8LB4x
 tOoPQTaQP/wnAOTTHMp2ugZQdFOoNrwHQdjdBGTdXfcmknQV8Jy2VB8Bq8/a64agUmyHGOf11KE
 Ku3gJS6eQYl5ggbF5uGvMl2tS234v3+OTN/PXzSBSxWWK0qIzOTtgrjJzTGWA7iSChH1bubeSqS
 j3mmjr9A==
X-Gm-Gg: AZFdTZd8Ae2t9kQZArJ0DADaOxXeTxyqXC9p9PB6hSXp5KdJz2zBz1v4GbRu2tB50vd
 8HAV7aobx60dC5cRvYHd/+wx1EHtFX31rRU5E8L8LvQKCRAF7kyLPlCew8eJ40eX61z9BjYfTGj
 k4HyCv5JP4E7bU2rEy3gpUNV4MgVLMOkTLxpx6BNTOyTHmlVzIgl0B6Qvj1M1MuVzFY7ONanjoP
 joA3SNePSAbNX1t8JFQ4d8U6uweQjD1dwOVbtsiX1WfEzGThcqbYBIBamnKwTn/3GAdqZp//gTd
 WDNgFDEtzD3/OcwzxHJLMkxw9KS9mX3QNZHIh8lbOyFZDRjuXx/A20Ja0hRM1usHWUETjylQgWj
 udWdFZJiBkWxsJ13hvxrAicLfAW8F5R8oyGICuj4J/dAhYTRCs9qSxLUKq46nlplZpZSQJu9/j6
 aIhMs7kwo/Bw00K1jctIKX6MgvYPIUDYATL9y7zfHqXkt5aecLJTLTKEEni/NlM4TC8u1v72T03
 QcIuM9dLGiLuU1vQ7x3VMpXQwPOhRP55/MDng0m2c381rsaNZE4L0ZJ9CbeUgGinyXYgcotJsGE
 GKxoajQrSzYeg/bStI1EB3KcOS9yOIFJstKJBucgmhidcStpbagjEKOpML15g7wC92Ck67wyzr8
 9RywbKCRjRWMSJ+oMyRH5pWev6vtqCjO3m2tuaBDXQZ7PpB3ccRhrs9LJxJEa9ZcaysnK4bZml/
 B2XPwVNqRhBuQHkA==
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bbe40234eamr33183185e9.16.1796305739370; 
 Thu, 03 Dec 2026 05:48:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm80594155e9.3.2026.12.03.05.48.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:48:59 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:48:56 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22
X-Gerrit-Change-Number: 1860
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1860?usp=email>
X-Gerrit-Commit: 7f025ccb993f974b4c2c82efd5fd1253f4a957b9
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 13:48:56 +0000
In-Reply-To: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
References: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzQ1NDE2MDAwLkllMjAyODk3MzdkNTAyYTI1ZWVkYzYwNjc3ZDNjMzUwZGRjM2IzYzIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b7622736151b47f2a38c2468bdbb2e8ca68b4140-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ7BK-000000008C5-0egr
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
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2088469007717779618=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2088469007717779618==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="LACuadtWwgw="; charset=UTF-8

--LACuadtWwgw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Mateusz Mazurek, Ralf Lici=2E

Arne S=
chwabe has posted comments on this change by Arne Schwabe=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail )

Change subject: Add pyth=
on scripts that demonstrate using the dpc1 ACC protocol
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 9:

(4 comments)

Pa=
tchset:

PS7: 
> https://sashiko=2E [=E2=80=A6]
Done


File sample/manageme=
nt/acc_dpc1_client_demo=2Epy:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
860/comment/11a3eaeb_38d10d55?usp=3Demail :
PS4, Line 86:                 "=
ver": "1=2E0",
> In my lab Connect 3=2E [=E2=80=A6]
Acknowledged=2E I now e=
choing back the correlation id and add a timestamp if they are present in t=
he request=2E


File sample/management/acc_dpc1_server_demo=2Epy:

https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/c3b278ba_41161524?usp=3Dema=
il :
PS4, Line 123:         dpc_cmd =3D {"dpc_request": {"ver": "1=2E0", "c=
orrelation_id": "n/a", "timestamp": "yesterday", "client_info": True,
> cor=
relation_id: no fixed format is enforced (any string works, e=2Eg=2E 'n/a')=
=2E [=E2=80=A6]
I will add a comment about this for now and adjust it later=
 when we come to a decision about this=2E


File sample/management/acc_dpc1=
_server_demo=2Epy:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860/comment=
/cd21162b_252c08d8?usp=3Demail :
PS9, Line 81:         if kid =3D=3D client=
=2Epending_dpc_kid:
> This also accepts a response that contains only error=
s (Connect sends that for an invalid request),  [=E2=80=A6]
Do you actually=
 actually have an example of an error reply? I never got that from Connect=
=2E Either it send me a response or completely ignored me=2E



-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c=
350ddc3b3c22
Gerrit-Change-Number: 1860
Gerrit-PatchSet: 9
Gerrit-Owner: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Mateusz Mazurek
Gerrit-C=
C: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Mateusz Mazurek
Gerrit-Attent=
ion: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Comment-Date: Thu, 03 Dec 2026=
 13:48:56 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Re=
ply-To: Mateusz Mazurek
Comment-In-Reply-To: Ralf Lici <ralf@mandelbit=2Eco=
m>
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--LACuadtWwgw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Mateusz Mazurek, Ralf Lici=2E </p>
<p>Arne Schwabe ha=
s posted comments on this change by Arne Schwabe=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail">View Change</a></p><=
p>4 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"m=
argin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #7:</a> </p><p><blockquote style=3D"=
border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">https://sash=
iko=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li><li style=3D"mar=
gin: 0; padding: 0;"><p>File sample/management/acc_dpc1_client_demo=2Epy:</=
p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/11a3eaeb_38d10d55?usp=3Demail">Pa=
tch Set #4, Line 86:</a> <code style=3D"font-family:monospace,monospace">  =
              &quot;ver&quot;: &quot;1=2E0&quot;,</code></p><p><blockquote =
style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">In =
my lab Connect 3=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Acknowledged=2E I now ec=
hoing back the correlation id and add a timestamp if they are present in th=
e request=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File=
 sample/management/acc_dpc1_server_demo=2Epy:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1860/comment/c3b278ba_41161524?usp=3Demail">Patch Set #4, Line 123:</a> <c=
ode style=3D"font-family:monospace,monospace">        dpc_cmd =3D {&quot;dp=
c_request&quot;: {&quot;ver&quot;: &quot;1=2E0&quot;, &quot;correlation_id&=
quot;: &quot;n/a&quot;, &quot;timestamp&quot;: &quot;yesterday&quot;, &quot=
;client_info&quot;: True,</code></p><p><blockquote style=3D"border-left: 1p=
x solid #aaa; margin: 10px 0; padding: 0 10px;">correlation_id: no fixed fo=
rmat is enforced (any string works, e=2Eg=2E &#39;n/a&#39;)=2E [=E2=80=A6]<=
/blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wr=
ap: break-word;">I will add a comment about this for now and adjust it late=
r when we come to a decision about this=2E</p></li></ul></li><li style=3D"m=
argin: 0; padding: 0;"><p>File sample/management/acc_dpc1_server_demo=2Epy:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/cd21162b_252c08d8?usp=3Demail">=
Patch Set #9, Line 81:</a> <code style=3D"font-family:monospace,monospace">=
        if kid =3D=3D client=2Epending_dpc_kid:</code></p><p><blockquote st=
yle=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This =
also accepts a response that contains only errors (Connect sends that for a=
n invalid request),  [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Do you actually actually=
 have an example of an error reply? I never got that from Connect=2E Either=
 it send me a response or completely ignored me=2E</p></li></ul></li></ul><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860=
?usp=3Demail">change 1860</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1860?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 1860 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 9 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: Mateusz Mazurek </div>
<div style=3D"display:non=
e"> Gerrit-CC: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Mateusz =
Mazurek </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt=
;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Thu, 03 Dec 2026 13:48:56 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Mateusz Ma=
zurek </div>
<div style=3D"display:none"> Comment-In-Reply-To: Ralf Lici &l=
t;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-In-R=
eply-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></h=
tml>
--LACuadtWwgw=--


--===============2088469007717779618==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2088469007717779618==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2088469007717779618==--

