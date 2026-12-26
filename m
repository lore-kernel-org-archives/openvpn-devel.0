Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD51606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OuooeJTy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hCUurNwo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aExOqzek;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Fjj58fNi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=lFOCMywZb0Dt5AYQxyi+QmzW71R9Q4su+S2XF9b4+Qk=; b=OuooeJTyxbwNBgdWICH3Ts2wDJ
	CGQsVbuOsxR699emJrDYENjdb0WdpZ/DUhDqRnNL5qFm9ZSdfmKCO9mTdxQoSDr+yK+AG+mZO0bB8
	+ProVaxUiG2pa/3NOAiiXVb8KrZ5Z9Sx33zNPuvIK4fJDWfAZ28PIPx/53JYiG3QyXdo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQtz-000000006oU-37kH;
	Sat, 26 Dec 2026 12:29:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQtn-000000006nN-1OH6
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rZt/1EFKGeXfpmMxXm0LhaK8PGcWxi1bnlhSzdym+80=; b=hCUurNwoMiyOJhgNxwd2FCChls
 tQwHoxkZaK/diZX7pHzhpN1XnBHJfURMTa6VqgFa7QAADRaFxKdl9hV3OnXvNkfjedl+DroRfHGBr
 xnmtmEKljGl8OhoNHZwLnk86FEdzC82gW1mltKjuVRZK0RUIUr7TdfZxazswuA7AzjvM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rZt/1EFKGeXfpmMxXm0LhaK8PGcWxi1bnlhSzdym+80=; b=aExOqzekETOOYNzx18xOqQvNkD
 F4UCZQ/GwpcyNb6M39EiAY1BbhrCEwXwGRcTMwwp8R9QHU2Ye5HQWCYWYQiY6/x4Z7Ovs3X7kcF0C
 DuKRZUuN2baZ0FTDNN+wXFUAQ29Ql1j71IAlL0VsfGVzONqzaQcMMi2eE6EnraW4cRAw=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQth-000000006d5-1pns for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:18 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so2491647f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288151; x=1798892951; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rZt/1EFKGeXfpmMxXm0LhaK8PGcWxi1bnlhSzdym+80=;
 b=Fjj58fNi3wxVZeSlsgZkQIp1mHcPg0+gQHrkDXKKr+Seujb4KHnk6quiIYNhN0hILD
 hutnHushYmsDOepwc+8djktB2RrZAGXxaE+XkA5XOkXFeqpIP3sGvPk6cuqfRnEywzcg
 hQswscB8Wazyf0RAWB5ZNOyQF0KtQYqTcwu11CaFFuv8N5tXnMTATEItGPXdYE/tgPcr
 QdJxoNV3GEYShJzuWNzCykkJkdk64/To/IyrRXtfAUYzvpEaC3tp5d5BLPEAdjdBqJ09
 pvyjE9nrVJ4LfaOxbbf4pm3riJMycG8YJ2Ti/itOB1a3DpJcEiX6jGMt9eDhAwnjbpv9
 bqSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288151; x=1798892951;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rZt/1EFKGeXfpmMxXm0LhaK8PGcWxi1bnlhSzdym+80=;
 b=MBorr10+o8bEntvcPVqnIhDVSWRGsNi0+/qcvX2n9FsX0luHIiRoRrwFdOwMsaV1Hc
 yBqbYqBFmtkFYzqQ8IAPHbRr7sipWb9rMVji/HuP+/8bk+Fi0M8ihCVmlRwpWrgBIgMu
 tPNCC7cEuAhINeQjwCGesnw7aIA4GOaek1YWqZ9VX2HI4woh9O1pf7PQIznew9ztZTBC
 Xue62ky2TdrZ5OPWuqgT3GPyvaoYQFJ1wbVApblZyHA4sEn4bohQaPfDVjH66ZGyWSrM
 QU1yZKUT0F1Ba+5Z2ACLjLlM0ShxvApADZKFLFAQl1T3295YqVuN+6MSnRdFbwU0kC5b
 +Yjg==
X-Gm-Message-State: AB4q+uGPwXP7lQ9YfsjMCtqJDOg6G79VkiAFE9IhMo28y0YUT/hokJ10
 qZK+YSmM5TtmjhHniTq1JNtk1o9XDvGBQtlwYoKp+3PWgEP9YgykheShhyhON09+ITcaiqi1leJ
 f5SyF4JL/n5uDzsirswBuoX8SYUuiWDty7LdaDTS+uppZ+FZavsxhfBxOwN8CwU/dRgRs5s8tsm
 4zVToMvw==
X-Gm-Gg: AZFdTZc0l5PDhTvar2ShmfsvYtmsigg65n5dXFWrPE6aqFERu/oUp4Gh+K6JPbS5Dqn
 CKh88NdPJqdDhFJV9F2IsNKljgB+RWz6ghymrihahaNz9xzXhY5onIGXR6amgrI3IRta79ymn+x
 8eDmHdLbE/fkxFA/ZGbvt/NZbcklDiPvi+XliDPYir5cvmR0mPuqlJ6zIyKyRhrhgtMpfIhlDeF
 Lvkh7uCe7VD+zvCybyfXFTQzWAB66W+f9ROwFfwVu9CeNhd84krhjpn22veqEhq8TonuXiwxjtF
 8Ws08bC1YPRDteRAzuj1yRygEFe0A2J9QPO97QCeVUlGpRSTnE+Mm2Mj2gsLGMHBZe9I4ez3Tbd
 9KDC1lABXqA2fkSilRZtMQ9PX8qTBNMQt+Pjc/fzCWR+cIEriCP8w3GGPzybf2OIgx55zFdjHBF
 Y2F+GMlShj6Ga2/wCQWC613bL/ZGg6PM8MOktFqR6VBgnUPSpu4ixM9j2ZJ8l9802whfBz8ysJ0
 jrhgcOY2muOopfz7Skzd4vOJ4mYtKxhm0pBQKwnqDbPWHc8wK5+2UO61wBHgqg9Lx1/aGaxllj+
 IxyQKry/YSw6n3Y6fJvr/a0W+K9Jwqv5HAF8NSAJGSO5Ou4XatvHzWMsGJQTGf57V5A49mDGsHi
 l6fsiPXmE4I1n5gq2VKwNDZz6u62m3Kvj/q+5uvXWgGbVSDNxejq28/9azEpny4vTDeDgFz58Fg
 zI3Km55Tgo/LyVX3OP7b4+Al+1GwhGHf6N9XXkQXo8r3zsrDeDb5eMb7/y8T4=
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id
 5b1f17b1804b1-4bdcf8d76a3mr242125925e9.25.1798288150706; 
 Sat, 26 Dec 2026 04:29:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102afe0sm468645095e9.6.2026.12.26.04.29.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:29:10 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:29:10 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b
X-Gerrit-Change-Number: 2494
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2494?usp=email>
X-Gerrit-Commit: e19bacaeb0cc96c13c2834cbffd5ecfc8001a374
References: <gerrit.1798288149000.I81a38a85f558485c70efd80ccd0cfa2ebe3f249b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQ5MDAwLkk4MWEzOGE4NWY1NTg0ODVjNzBlZmQ4MGNjZDBjZmEyZWJlM2YyNDliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aa53e5ffd8a5ce89e757c42ae4c7fbfb89eff63d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQth-000000006d5-1pns
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: check that
 pkcs11-private-mode is parsed correctly
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5552972229509678777=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5552972229509678777==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RYOLyuryPYw="; charset=UTF-8

--RYOLyuryPYw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2494?usp=3Demail

to review the following change=2E
=


Change subject: options: check that pkcs11-private-mode is parsed correct=
ly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: c=
heck that pkcs11-private-mode is parsed correctly

The result of sscanf() w=
as not checked=2E A mode that is not a
hexadecimal number was ignored witho=
ut any message, which normally
leaves 0, "determine automatically", and "2x=
" was used as 2=2E

Print an error instead, in the same way as for remote-c=
ert-ku=2E The
mode is a mask that is passed to pkcs11-helper, so the value =
itself is
not limited beyond the size of the variable=2E "-1", which became=

ffffffff, is refused as well=2E

Tested with correct and malformed modes: =
5 of 8 checks failed before,
none with the change=2E Not tested with a toke=
n=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: I81a38a85f558485c=
70efd80ccd0cfa2ebe3f249b
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava <ca=
milomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E6 <noreply=
@anthropic=2Ecom>
Claude-Session: https://claude=2Eai/code/session_0194Lx4Q=
j2w4EgeFxwakRVsr
---
M src/openvpn/options=2Ec
1 file changed, 10 insertion=
s(+), 1 deletion(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/94/2494/1

diff --git a/src/openvpn/options=2Ec b/src/openvp=
n/options=2Ec
index 68d8062=2E=2Ec0d2eed 100644
--- a/src/openvpn/options=
=2Ec
+++ b/src/openvpn/options=2Ec
@@ -7693,7 +7693,16 @@
 
         for (j=
 =3D 1; j < MAX_PARMS && p[j] !=3D NULL; ++j)
         {
-            sscan=
f(p[j], "%x", &(options->pkcs11_private_mode[j - 1]));
+            char *e=
ndptr =3D NULL;
+            unsigned long long mode =3D strtoull(p[j], &en=
dptr, 16);
+
+            /* strtoull would also accept a sign or leading w=
hitespace */
+            if (!isxdigit((unsigned char)p[j][0]) || *endptr =
!=3D '\0' || mode > UINT_MAX)
+            {
+                msg(msglevel,=
 "Invalid pkcs11-private-mode: \"%s\"", p[j]);
+                goto err;
+=
            }
+            options->pkcs11_private_mode[j - 1] =3D (unsigne=
d int)mode;
         }
     }
     else if (streq(p[0], "pkcs11-cert-privat=
e"))

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I81a38a85f55=
8485c70efd80ccd0cfa2ebe3f249b
Gerrit-Change-Number: 2494
Gerrit-PatchSet: 1=

Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--RYOLyuryPYw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">options: check that pkcs11-private-mode is p=
arsed correctly<br><br>The result of sscanf() was not checked=2E A mode tha=
t is not a<br>hexadecimal number was ignored without any message, which nor=
mally<br>leaves 0, &quot;determine automatically&quot;, and &quot;2x&quot; =
was used as 2=2E<br><br>Print an error instead, in the same way as for remo=
te-cert-ku=2E The<br>mode is a mask that is passed to pkcs11-helper, so the=
 value itself is<br>not limited beyond the size of the variable=2E &quot;-1=
&quot;, which became<br>ffffffff, is refused as well=2E<br><br>Tested with =
correct and malformed modes: 5 of 8 checks failed before,<br>none with the =
change=2E Not tested with a token=2E<br><br>Assisted-by: Claude Code:claude=
-opus-5-6<br>Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b<br>Signed=
-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2E=
com&gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;noreply@anthropic=2Ecom&gt=
;<br>Claude-Session: https://claude=2Eai/code/session_0194Lx4Qj2w4EgeFxwakR=
Vsr<br>---<br>M src/openvpn/options=2Ec<br>1 file changed, 10 insertions(+)=
, 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/94/2494/1</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 68d8062=2E=2E=
c0d2eed 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><spa=
n>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -7693,7 +7693,16 @@</spa=
n><br><span> </span><br><span>         for (j =3D 1; j &lt; MAX_PARMS &amp;=
&amp; p[j] !=3D NULL; ++j)</span><br><span>         {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            sscanf(p[j], &quot;%x&quot;, &a=
mp;(options-&gt;pkcs11_private_mode[j - 1]));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            char *endptr =3D NULL;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            unsigned long long mod=
e =3D strtoull(p[j], &amp;endptr, 16);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            /* strtoull would also accept a sign or leading whitespace */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (!isxd=
igit((unsigned char)p[j][0]) || *endptr !=3D &#39;\0&#39; || mode &gt; UINT=
_MAX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                msg(=
msglevel, &quot;Invalid pkcs11-private-mode: \&quot;%s\&quot;&quot;, p[j]);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                got=
o err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            options=
-&gt;pkcs11_private_mode[j - 1] =3D (unsigned int)mode;</span><br><span>   =
      }</span><br><span>     }</span><br><span>     else if (streq(p[0], &q=
uot;pkcs11-cert-private&quot;))</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail">change 249=
4</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I81a38a85f558485c70efd80ccd0cfa2ebe3f249b </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2494 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=
=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--RYOLyuryPYw=--


--===============5552972229509678777==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5552972229509678777==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5552972229509678777==--

