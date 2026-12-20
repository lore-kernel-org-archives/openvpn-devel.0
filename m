Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8996606A325
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iiC2nVcE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=i/PyMUOe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iv/oY7xy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=abAxCb/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vlnKutjiH7YEKINwKTNLMbd3JQkGuAfnfNRNWtPwwm8=; b=iiC2nVcEOytdw8Oa4+ZvRIYndp
	kIqfXPrMhbmO/+bmJg6pxLXwCkkcOUoXOosG7N5H2OdsiVD+l+lOtNUN56n6G/oF+fL/09BKYaheV
	qHWB1XWn2n3HsWNX3oDnirNLVuWZGQv4B1IKrY4duYj3FUNEFGaCnsjZHEXqy2DgdxKU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGzz-000000005CW-2A3n;
	Sun, 20 Dec 2026 13:30:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfGzw-000000005C7-0LRr
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:30:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VSofg+/BFtKazn75cbMa+iVjefSFiI9zHickEYigUJs=; b=i/PyMUOeo6BGO5HbxLEikvEeU7
 tXiJZoJmf7MT5LXHkb9IhV5ItTgyUdMr3X3anYxckBc9vvB41190AX0fihtwE/Fli8LqdNJTuLAXo
 XxXz9QjH+RfrnQtJd5m/8c8pbohezKOZ5klhzkGCFDfWVpV0BLb52BgEfNbkyWLMNIMM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VSofg+/BFtKazn75cbMa+iVjefSFiI9zHickEYigUJs=; b=iv/oY7xyY4r+pXMXKpcEZRrVdH
 P3NxdE0VpRqInnB6SLktW6R9jJrPznVYO5RGqwLiJcwgbRuysyK4svYsYM0VyWoLz7Cr0imDvR4AI
 40F+/05CCIPER5vNnO0JCWr55QyXpPoR6IT4uDTIJEjwmIZydbjOyg4UQCMYwfEsYzXI=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfGzv-000000004eu-1G4E for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:30:47 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so23835145e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 05:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797773441; x=1798378241; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VSofg+/BFtKazn75cbMa+iVjefSFiI9zHickEYigUJs=;
 b=abAxCb/cIdzh6+Prt7HczTWaL2E3x9jMR2x7Wz46Ya2gB+MSVY8/w12QRZvuxNdmjL
 mMWBderwc6kFr3aiZQQvVDWpPkQ5Agv4vsjcrVWyBVU3/x/hpUVTDZttzMf/tBtD2/Q7
 Mio9wSc0Owxp3B4J+Fb3c8YgMubNDkW9AbLzp8QBJ9fbmYBFbg+I6ajWR+GU9925fY/t
 MuLdhIMRV5caQ+X5xRIHXoPHlaDqWkTg0gbXs8cWZd+shncSAURpwuBPySqu9k0iz+eI
 BeNabSFK+GV11i2Dh8CWibJ/zcOJBTKA1Pahe0c092IVYUULHaqmkpEBDzsWYiE1fI7o
 dCOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773441; x=1798378241;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VSofg+/BFtKazn75cbMa+iVjefSFiI9zHickEYigUJs=;
 b=DqegSRkOdTtwUFEeOwq+lm1+W38SQa972Su9ZmEt+xiNewqvJBSt2/RkY21CSURz+0
 YwiNHHY+CHRgv7KMCReZZbCbtlccepR2TryLfBIxG0I1aAxiINRaeji/HeFvkJ69b1q2
 01yJqoUoP+tOzM0MLTb0RFQA0uAJMDvibJpm48SB2YOWYeUefGHm2MCtuAwW1r3FTqDl
 ZsETrCxyHtdWZfUGE+fX7ccqGHzBWSbaDJ90XBx8Kgr8HY9IE2KdzQ2EpPDiUKJseLt8
 BqbotvFJhd0U/8sSWkAWhu1DL6/4p+Gi2eoG0oFJcthnmrDxISNpZUVD2ybpnpDg+HG6
 jYJw==
X-Forwarded-Encrypted: i=1;
 AL+hErFqUmno0rA2Bkp+P1wLOZ/roLPBNONDw6aWF3wrfQd53IOTfhOpeyMvDqmX4isDVrciYdHmm/snHOllLSrr@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH97uM2BOF4GRFC4luo3F5AIhDzUzcdw6/pnnRfXNk/T6KPj4+n
 JQNLPWOLH0Dpef0qoge83g4EE2zaWfNj4qReqq82xJvJK0avE6s60fPuJEOSxMSvKdJFClKTgM4
 Jb9nzA8rMP92tkzNRAQVefShuuBCKPDG4CSmmQvM+ZYoOdpzp0N1dBXaB2SpqHhv29bMh
X-Gm-Gg: AZFdTZe8JnqEZTTDeBmTfUk64AWA2b/6gzZVHiBok85PqAtG/aaXqd2FdkOSgVYtV2A
 J2gu7MpJfZ7oKvSMpRSwGJsJmZ0e77ldfqs/S2ZIuRpUFa6i98iHyoQ3Y2lZQKByl9KshKsECpN
 6oRHSjt3oYtPSgGkBRtC5GU/A0E92iC41EOFvVcLOBLODZ3eS+8r8Twt04SktDtgO0HqseIY51u
 9mjKsqXuSxjMuEZqZeBWEEB6isMTm75Hr3qeMVupmk++CW7fv0cY8rBzSRwJ9rjJeyP1Z3kYoD1
 DQ+nMGehjbvQa3OTOMVx6uDyEqld12nEmsW9HYlLG3P7XdENwqiFcH8TFHqeKs8ggo85mcuzpKs
 xPYs8adDl6+S91MgY1CLJcEAqab3dTa5hCtyniYA782XxApxvLh3cKt/3+a8BQC1YS8cCWcWEOr
 iqnmqvCFzc2SKamSg/nBJIj+bBZaUWGUK6huWccZoTIpJk2GRYXCXytkOyiEs/VUE1vlCTAm4Db
 TJRaILAp+xlvzzitOLZPeqbN21OBmU9eTIyXi9l7ri4XkI0GLQiUP/+3+Bwz/r2netFU01YVzJt
 66NCaH5yWR9DBEnIR9MhQ3SwE9uRsHmA4Csl1OoTFEBFhNEt9sk1DhvbG1q8eGoTNZdjKhhlaNL
 5Zqa/QViX3ZmXRSD1iIGQeIRh2dUKEUerqjEj8ZEfXfzDlVoDiwxO5ZzzrUUSNvVugNbGZ7IcUd
 RFqLfiRIZCm/X0peIqbMngAo/emQggjkWVQ53pTg==
X-Received: by 2002:a05:600d:6506:10b0:4bd:a1f2:6145 with SMTP id
 5b1f17b1804b1-4bdb253d2a6mr50024295e9.10.1797773440547; 
 Sun, 20 Dec 2026 05:30:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm137762765e9.14.2026.12.20.05.30.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:30:40 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 13:30:39 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
X-Gerrit-Change-Number: 2447
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2447?usp=email>
X-Gerrit-Commit: 43ed807da09f2492157a932693620f6bf3bd9677
In-Reply-To: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
References: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjAzMDAwLkk5YmE4ZDMxMTcyYzUxZDM0YjE2NTg5NjE5YTZiOTE2NjhmYTIzNDZjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <06ce88ee65e296caf0e6e97e8e20dcf20e5cc186-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfGzv-000000004eu-1G4E
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_openssl: Have
 OpenSSL clear the received control channel plaintext
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5234040732911624325=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5234040732911624325==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nZbkC+vXlv4="; charset=UTF-8

--nZbkC+vXlv4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2447?usp=3Demail )

Change subject: ssl_openssl: Have OpenSSL c=
lear the received control channel plaintext
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_openssl: Have OpenSSL clear the receive=
d control channel plaintext

The control channel carries usernames and pass=
words, auth tokens and the
key method 2 key material=2E OpenSSL keeps recei=
ved plaintext in its record
buffers until it is overwritten and frees those=
 buffers without clearing
them; with SSL_MODE_RELEASE_BUFFERS that happens =
whenever a connection
goes idle=2E On a server, the password of every clien=
t that authenticates
is left in freed memory this way, and the key method 2=
 material that
key_state_free() now wipes is still present in OpenSSL's cop=
y=2E

Set SSL_OP_CLEANSE_PLAINTEXT (OpenSSL 3=2E0 and later), which makes O=
penSSL
clear the plaintext after passing it to the application and when the=

connection is freed=2E LibreSSL and older OpenSSL versions do not have the=

option and are not affected=2E

Found by scanning freed heap blocks for a =
known password while a client
authenticated against a server (--auth-user-p=
ass, --auth-user-pass-verify
via-env, OpenSSL 3=2E5=2E9): in each run the s=
erver freed three OpenSSL record
buffers holding the password, plus 10 to 1=
2 blocks that later reused that
memory=2E With this change, none=2E

Assist=
ed-by: Claude Code:claude-opus-5-5
Change-Id: I9ba8d31172c51d34b16589619a6b=
91668fa2346c
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Acked-by: Raz=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2447
Message-Id: <20261220100033=2E8914-1-gert@greenie=
=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261220100033=
=2E8914-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/ssl_openssl=2Ec
1 file changed, 7 insertions=
(+), 0 deletions(-)




diff --git a/src/openvpn/ssl_openssl=2Ec b/src/open=
vpn/ssl_openssl=2Ec
index 88644c4=2E=2E41ec9c3 100644
--- a/src/openvpn/ssl=
_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -273,6 +273,13 @@
 #ifdef=
 SSL_OP_NO_RENEGOTIATION
     sslopt |=3D SSL_OP_NO_RENEGOTIATION;
 #endif
=
+    /* The control channel carries usernames, passwords, auth tokens and t=
he
+     * key method 2 key material=2E Have OpenSSL clear its copy of the =
received
+     * plaintext after passing it on, and when the SSL object is =
freed, instead
+     * of leaving it in its record buffers=2E */
+#ifdef SS=
L_OP_CLEANSE_PLAINTEXT
+    sslopt |=3D SSL_OP_CLEANSE_PLAINTEXT;
+#endif
 =

 #if defined(LIBRESSL_VERSION_NUMBER) && (defined(__GNUC__) || defined(__c=
lang__))
 #pragma GCC diagnostic push

-- 
To view, visit https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2447?usp=3Demail
To unsubscribe, or for help writ=
ing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=


Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
Gerrit-Change-N=
umber: 2447
Gerrit-PatchSet: 2
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ec=
om>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revie=
wer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>

--nZbkC+vXlv4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2447?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">ssl_openssl: Have OpenSSL clear th=
e received control channel plaintext<br><br>The control channel carries use=
rnames and passwords, auth tokens and the<br>key method 2 key material=2E O=
penSSL keeps received plaintext in its record<br>buffers until it is overwr=
itten and frees those buffers without clearing<br>them; with SSL_MODE_RELEA=
SE_BUFFERS that happens whenever a connection<br>goes idle=2E On a server, =
the password of every client that authenticates<br>is left in freed memory =
this way, and the key method 2 material that<br>key_state_free() now wipes =
is still present in OpenSSL&#39;s copy=2E<br><br>Set SSL_OP_CLEANSE_PLAINTE=
XT (OpenSSL 3=2E0 and later), which makes OpenSSL<br>clear the plaintext af=
ter passing it to the application and when the<br>connection is freed=2E Li=
breSSL and older OpenSSL versions do not have the<br>option and are not aff=
ected=2E<br><br>Found by scanning freed heap blocks for a known password wh=
ile a client<br>authenticated against a server (--auth-user-pass, --auth-us=
er-pass-verify<br>via-env, OpenSSL 3=2E5=2E9): in each run the server freed=
 three OpenSSL record<br>buffers holding the password, plus 10 to 12 blocks=
 that later reused that<br>memory=2E With this change, none=2E<br><br>Assis=
ted-by: Claude Code:claude-opus-5-5<br>Change-Id: I9ba8d31172c51d34b1658961=
9a6b91668fa2346c<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<=
br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447<br>Message-Id: &lt;202612201=
00033=2E8914-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2E=
org/openvpn-devel/20261220100033=2E8914-1-gert@greenie=2Emuc=2Ede<br>Signed=
-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openv=
pn/ssl_openssl=2Ec<br>1 file changed, 7 insertions(+), 0 deletions(-)<br><b=
r></pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_open=
ssl=2Ec</span><br><span>index 88644c4=2E=2E41ec9c3 100644</span><br><span>-=
-- a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_open=
ssl=2Ec</span><br><span>@@ -273,6 +273,13 @@</span><br><span> #ifdef SSL_OP=
_NO_RENEGOTIATION</span><br><span>     sslopt |=3D SSL_OP_NO_RENEGOTIATION;=
</span><br><span> #endif</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* The control channel carries usernames, passwords, auth tokens a=
nd the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * key me=
thod 2 key material=2E Have OpenSSL clear its copy of the received</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+     * plaintext after passi=
ng it on, and when the SSL object is freed, instead</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * of leaving it in its record buffer=
s=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef SSL_O=
P_CLEANSE_PLAINTEXT</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    sslopt |=3D SSL_OP_CLEANSE_PLAINTEXT;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#endif</span><br><span> </span><br><span> #if defined=
(LIBRESSL_VERSION_NUMBER) &amp;&amp; (defined(__GNUC__) || defined(__clang_=
_))</span><br><span> #pragma GCC diagnostic push</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Dem=
ail">change 2447</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2447?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2447 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Han=
saem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emu=
c=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--nZbkC+vXlv4=--


--===============5234040732911624325==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5234040732911624325==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5234040732911624325==--

