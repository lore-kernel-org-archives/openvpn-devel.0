Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE61606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mRBCGhfr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kE5Iplqu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ix7dX1dj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OECI+em6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1fI9svvT4BpaWVfXTyj0WbQKzSpiGK1T+tgUXb2Cub8=; b=mRBCGhfrYU64SunaQPQDG42Hn7
	5CN0KC8nHcMCEJTRQiJ1qU1Pvp07449TGdWimVarIQ9a+AOcze0H0jp4DHgYrllkqXRDchzFGFKIg
	TxnVsYONhYeP2B0qv3U4Q1j7ywHrJPCsFLNwAZcapwthgAuLF44we9LEVnguN6lopMyU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc1Wv-000000002AX-0FU1;
	Fri, 11 Dec 2026 14:23:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc1Wu-000000002AR-0so7
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 14:23:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FqssT2pi2S2bfxr9qHMluByZ79nYuAG3M6p0HyVaYPk=; b=kE5IplqugGPGZPZAJTp993U9lO
 ZP+hfmsK/C8uIcXdVYhad3U55i+q6wm/6EoyRUolyB0h1fQw6l47+aATuIFauxrHbEUhsv0rz2PPF
 wiSslvAq7TC8QfZ0s5vDYRuShvjIqf71LU1NR8tnTwnCN0zjf2gxDGwnGidWESFxW6PE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FqssT2pi2S2bfxr9qHMluByZ79nYuAG3M6p0HyVaYPk=; b=Ix7dX1djQCQySK13bKvJA2XCVN
 bpUpruQ87vJIl05cq+9vROUIt1nKAXyvw8mjOL6wlKlnjNueIcLYSPQNeUqmyf/n4bcmFoo2C7Sxc
 sppj8gJuKgU2NBPmM2196H3jrwLZHCWg4oPXEruQb0zp6fTabpINUtG0qCOoNCQATIf8=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc1Ws-000000002sf-2IzD for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 14:23:24 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so11433095e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 06:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796998996; x=1797603796; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FqssT2pi2S2bfxr9qHMluByZ79nYuAG3M6p0HyVaYPk=;
 b=OECI+em6qcdHa9Xrz0lOhEzAT8KYln/LU13aMuiHHNK0iOZ7UHIG+Dd8+lIGGq7J+O
 r5Qv+XkNdRE0QjVPIpJvPfZuzRmhoHNTrwvQ4iMzKj1XFyd47O1lgmxFfG5STqe8xvkf
 RsZ2USubfeAntCvaGpEVoin0fvws7QeurQgNUHcikpIRhcq648LxR0iJzgrTMf4D/vfu
 OQ5SmhjLxCBiLfcHOil4ueV3DFtu5HPiikoA4d84y7+rFdaFkR0++cjhke0aEOMvsJvj
 CjUb1gt78WvbRSTSlA7nhkVpGjV9rumZ0UjaJbCW/IJkBkREMemNt7LakiGdC7Gt8SJI
 2uuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998996; x=1797603796;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FqssT2pi2S2bfxr9qHMluByZ79nYuAG3M6p0HyVaYPk=;
 b=w+eu3wU7vHZLl4XwygSlKFTZlnGrY3AUIFaqjT6l/Sr6T5cGtFe9pSIb0mblEHeTd8
 my7plrthqGhAqktQfsidTOLpMCWCbfeyWTZHXAkpiJKmgmho91Px5VGpwUY9XXEMYLMY
 U6b0KJGhQ/mwDUqMdQ3rIgVdlwbIt47tsviXUnlYIv5gfcIG9UM4lhLJ12uc0Oc5/DMT
 kXq6DwjbsGcrazPeM3iAd3L9f9h+Qz+VtlC7UiUyDt43a83eOugSqGXZGV24Z0HpRJlj
 fXwBOazEMTs+w9ZKJmghGPD0YKCPWgJNnHxbFfq2EcADC5rlrHm+VoJRbgMyW2R7MM+j
 Nxyw==
X-Forwarded-Encrypted: i=1;
 AL+hErG2F9O1sNEFVet3RAfUuwxN2Yo+7PRWCupgEFyhPYjRl3HdiL7ZRf7V+OZFx3lQKuzOMyEmn9GQeSJTslXa@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8UpnXTw9cRZ59brBUyhf+2sw87FKlGkDwQbUgxO3N0R8QlAhUi
 v3IVl1g0psFCYVUpujUL3CbZb4prmT3R2Z0VhJIl0AaomvVhxH+M+uBbFfuwJwema40KiQFvP8n
 /ZVCmmI/AhKn/9umWPRSsLZgy//rrClYyrtw1Xpj/wtUp5w2xPXwjvpC0ZYVkJACWsQCU
X-Gm-Gg: AZFdTZcVJ9cHImeyJUdk2gmTHULeO49lfDKgqsKUu+sm6cGqxmAAjm6h+McGfWbJLqT
 Kl2EaTOOTyyK5UR6GDOd5+4Xek7a8Fkr6wBpF4CHJSZEptCUAKVSU0rfSplxEikB34iH8giG9Qn
 WbxokVawDow25BoSo6nWHZI4CYVCZgvnxdSRqh203ps9fzJMhTtwZ4BYYjRu0GIn8/7ICjaZycK
 OY6JUqk33v9VHWqMHqJN+fAv5Vn8hKUnL4vzE3AQEUrJp0Hr4AqDj3LWobZ3uI38VJGorfnkjUq
 6lf8Lg6w2636L+7PwBxJnXyamYIDkPjLfsRryGQn4kn+UbJOgWnkXmS4wsyk3XPk97GCqBI9Hjr
 Jpq+ZoueupkRg/kEuvdxiYWlwI/Xb9jduk9AUvYmlsV9KFRE4W5gsJ7W0foCwm3rmO87xTOLVUf
 YNjxd/JwxXGCe7/4yp5E3dTCJWYyM4IeXMlSHUfNvbkatWp8GiqVeZy6IMe9+JfGsoyqml7fPp/
 f0sibaP+E751nZim5+v7AsoidEh1K57Gd/S/mko4LDapBFG+01aQvvVHtCwrXsU7xTFqGdHDG9i
 Pyc7DxIgYo8KGrWCPoRkVyGt9B8dZZTPteuQZvECounzE1Tz49jUm7MYkm0k+pQPfq8geoNp2Zo
 Xzze0DbCTugGSfuiSQiCtBRwsdSEae/OIV7YQpDZLU4/LTO7yjWg7V4BwmpW+Mt+00gr2/y5v66
 GNHMHFPvcSfJI5FAFkNbM6MYMqRugDIi+K0WzY
X-Received: by 2002:a05:600c:a00e:b0:4bc:1e19:74d2 with SMTP id
 5b1f17b1804b1-4bc27a456c9mr51767745e9.35.1796998995718; 
 Fri, 11 Dec 2026 06:23:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2fea6762sm7561745e9.11.2026.12.11.06.23.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 06:23:15 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 14:23:12 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 36
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: a145e143e70e1b15a7113c83f3cfd5d3ef8870cc
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 14:23:12 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a596defcb98f68d67cd2d858489d318c6d11d227-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xc1Ws-000000002sf-2IzD
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0380607009236540894=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0380607009236540894==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qS6mY/kFIho="; charset=UTF-8

--qS6mY/kFIho=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 36:

(3 com=
ments)

File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1747/comment/01c1f38c_2f9def94?usp=3Demail :
PS33, Line 217:   =
  if (!probe_build(run, run->id_base + (uint64_t)run->n_sends, &probe)
> Th=
e spec says request_id must be (secure) random, because it protects against=
 spoofed replies=2E [=E2=80=A6]
Done=2E Each probe now draws a fresh rand_b=
ytes() request_id in probe_send(), so seeing one probe tells an attacker no=
thing about the next=2E The reply also has to come from the address its pro=
be was sent to=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment=
/cf4100b0_d3a13a0a?usp=3Demail :
PS33, Line 501:             uint8_t data[2=
56];
> Magic value=2E [=E2=80=A6]
Done=2E The receive buffer is now TLS_CHA=
NNEL_BUF_SIZE + 1=2E Anything up to a control-channel packet is parsed and =
its unknown TLVs skipped=2E A longer datagram fills the extra byte, so we c=
an tell it was truncated and drop it rather than parse a partial one=2E


h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/d1aecaae_8adc5e4e?us=
p=3Demail :
PS33, Line 739:         =2Eflags =3D 0,
> If I understand the c=
ode correctly, this patch never continues a handshake from the reply, so it=
's p [=E2=80=A6]
Done=2E Every probe sets PROBE_REQUEST_FLAG_PROBE_ONLY, so=
 the server's connect_lifetime 0 now means "probe only" rather than a refus=
al=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9=
f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: =
36
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mand=
elbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan Karger <steffa=
n@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Comment-Date: Fri, 11 Dec 2026 14:23:12 +0000
Gerrit-HasComments: Ye=
s
Gerrit-Has-Labels: No
Comment-In-Reply-To: Steffan Karger <steffan@karger=
=2Eme>

--qS6mY/kFIho=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Ch=
ange</a></p><p>3 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe_client=2Ec:</=
p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/01c1f38c_2f9def94?usp=3Demail">Pa=
tch Set #33, Line 217:</a> <code style=3D"font-family:monospace,monospace">=
    if (!probe_build(run, run-&gt;id_base + (uint64_t)run-&gt;n_sends, &amp=
;probe)</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; marg=
in: 10px 0; padding: 0 10px;">The spec says request_id must be (secure) ran=
dom, because it protects against spoofed replies=2E [=E2=80=A6]</blockquote=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Done=2E Each probe now draws a fresh rand_bytes() request_id in probe=
_send(), so seeing one probe tells an attacker nothing about the next=2E Th=
e reply also has to come from the address its probe was sent to=2E</p></li>=
<li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4p=
x;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/cf41=
00b0_d3a13a0a?usp=3Demail">Patch Set #33, Line 501:</a> <code style=3D"font=
-family:monospace,monospace">            uint8_t data[256];</code></p><p><b=
lockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 =
10px;">Magic value=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Done=2E The receive buff=
er is now TLS_CHANNEL_BUF_SIZE + 1=2E Anything up to a control-channel pack=
et is parsed and its unknown TLVs skipped=2E A longer datagram fills the ex=
tra byte, so we can tell it was truncated and drop it rather than parse a p=
artial one=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p styl=
e=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747/comment/d1aecaae_8adc5e4e?usp=3Demail">Patch Set #33, Line 739:</=
a> <code style=3D"font-family:monospace,monospace">        =2Eflags =3D 0,<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">If I understand the code correctly, this patch never =
continues a handshake from the reply, so it&#39;s p [=E2=80=A6]</blockquote=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Done=2E Every probe sets PROBE_REQUEST_FLAG_PROBE_ONLY, so the server=
&#39;s connect_lifetime 0 now means &quot;probe only&quot; rather than a re=
fusal=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff=
717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 36 </div>
<d=
iv style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Fri, 11 Dec 2026 14:23:12 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Steffan Ka=
rger &lt;steffan@karger=2Eme&gt; </div>

</body></html>
--qS6mY/kFIho=--


--===============0380607009236540894==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0380607009236540894==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0380607009236540894==--

