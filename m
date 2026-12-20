Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2707D606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 15:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=P2Sc8qzk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=K6IRt/eq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hn+SbAeg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GwFPhxSH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FNzVBIMkva9tvtMR+nm3aP50M4FtSJelpooMN2knOiw=; b=P2Sc8qzklg7/gRjTh291Eoovqx
	DfVlA0jDIJq6Pyzew9t0xw6Lefa+HN3iGOuWKn+4X5IsmjhgIhnKYOJ5bZ6U+fwrDfqjuG2tpy2+U
	z3McvJwQVmULGi3r2asjhT29B71kQZCcCUmfT37G4m06ndHFtSXGXHyU7H0oijwLvObA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfJDE-0000000006N-26tE;
	Sun, 20 Dec 2026 15:52:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfJDD-0000000006H-1m4G
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 15:52:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D6Nwvw5Qr47oFZfr7/iJsfxKHP5OBFL2NTT5haAIsu8=; b=K6IRt/eqE5A/BecLqFSD1t9Oe/
 ZZ0+cCrNAs2OEyNz5knsAw7Fj/pwDP6GYStVEZ6uSylXxUjpNUgFN+2NL4jRXr2HeMtbCva+t1022
 pH4SdeB9bz0+/oekPP4xa/XjSHYdAf1H2uCwvFmXuu5wD2l7Q2swV1/5AAUxaD0cD8Rw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D6Nwvw5Qr47oFZfr7/iJsfxKHP5OBFL2NTT5haAIsu8=; b=hn+SbAegw5YkHw25tPyqKFiE5a
 CingZqHUcWt24pqApUh3F2z87OnedsN2RVASZ2kDrOU3wXIIRy0x2UCAEcX3HRjYd4n43MGO0GZQT
 ceSd7HQE10miVEd6RgQrQg+lFUkzCCy9LQK7MSTxsO/8e++reLVeMgplb9fz8RbXy3Dc=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfJDB-00000000829-3krc for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 15:52:39 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so35389805e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 07:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797781951; x=1798386751; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=D6Nwvw5Qr47oFZfr7/iJsfxKHP5OBFL2NTT5haAIsu8=;
 b=GwFPhxSHuqzmYq4zkdCBH0xNwaRAJy1hu8u6Beh7AHq6FZ2PCYkQuHfDpPABHHw7kK
 TxR0b/+mqAIMehmwTo5yIRSggnuXX0ASf5NQJOUpnVTFz2FTRfQRa84LL+x1xUIBEI+h
 i2qTVkZxACcmV5QqR8chsUkraleOpQ7fzso28LB40GSCXTT11Nz1e8Y7PVQjaC3tx4oZ
 C+cyluXOMA/qqtVNiknBHQQczZAEUJlBQXYnEybN0F6BDklInrEXjAVNvI1S35XZXuSm
 fZCVuIODMXerCwDVRYuA27gUPm67CNMS/w7civgQKZ5OWsAdc/pM11W+2g3nXZuNbAYY
 mULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797781951; x=1798386751;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=D6Nwvw5Qr47oFZfr7/iJsfxKHP5OBFL2NTT5haAIsu8=;
 b=pu+KG2MLkzJOW94dSRmUCdd7ThOzOREd9vuYhTXNChKKfycFZtFBZ+2axWtuQFnx9o
 iITF7hQu4c3b6SVVHr9+IubBedRwlBvv743UG5z4iZdDWyZKJ+g5iUZe98xiX4EiOFIc
 P24hm6qT9ebq0fQuCaqVjA7VmB1gEtVIHi8FopwsKr04+ywfXlF/hA9xBVhIuw3P+Y9K
 jutYO1+4hBExre4u/VTCM2VlLuGfgRoxxPcahHSB7TmdeMoCZXxd1dA+G2GAvEiuvRvN
 KKDTvMIQ5MRtL6os8sI1mwnydSXJyBh7XQ5NEc8aq23jtBzAR81i9wK9aZxQGE3VFbNZ
 GsvA==
X-Forwarded-Encrypted: i=1;
 AL+hErEKFDK0D3MU3L2p27Tn34dGMYX0DJLnCGc5SQxjTCdDC+s6XRi7/AmU5iVxqFT/cfLHNo4Tz/sPCP+ClQhN@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE8jFSSH/i5VS4QwECc3EL25446mSl3+mQcs91/YhFP4CSQMavx
 RkC0/4aRKfAzWUGreLv0+Ra2K5A9DGX1CswMu9ieoyJ0XQxOyu+9d1SnjuzRAcOlGFthMZC6Cfj
 U9S6PFiuIqKJ76AMkG97LGwsEBgCejqXLVL9LoMD2KSa7RVpav3lYCX+s/bTqL7HRklMmuA5Get
 YbHR89+g==
X-Gm-Gg: AZFdTZeTjliT2TSWxa4MAh7OOsjc7nYJS4Qu0ha17ZfY27iSbTv7wmZDDHGaZiXKtf6
 Z3r+Iipi931auhbqG6EEq3xQHFsW832zE/PEDjUf7fIm1hoy8JqfJE1rJOMbFygvCgmYKlJD1rB
 RGQPZmCzhQ90rUO/LSJTSFBm/7vAcwSdWmsrm46JTegJpUWjiGHEiQE3xDnwgdRD2UKG/ewJRpB
 J88gm902TtEQIj9ee0sUdpnwPM9KhX22iZreUbRg6sP6WyZ0z1fxMx6M5u6mE1g/69Fq4zhvBnJ
 Zps7XJQZ1uIe7iKU+0uPJYNhrrl/HbERhPSOubbiiwREWJ+peln2CHZOtcaWetMb0WQfGuEh4br
 ipaV/zl5xfehgorbdtTINn9tErCpwgQEFJh0j21bOKrpNc2Pg5w6RRpiE2dQTWG5HjHHCKndP3R
 0SBm1ApMv3ymmv65rSVO7OsT80NAV64W8qPIkcVMB27tLA6pEfLnJozFuM2U3q6VqYo4EAastNK
 6mYFNeV9StbGohLZ42dTLvgnDQoTeA5HLId97rHOcWMc70sp06bNeiYN8RSUHGcZPX2ezRGVWU3
 iDR6lZoIrrbnpCo1qsX0/GwX8VlQaFwyV/nkQ1S2NtqPp8bHsB7FarZd9/Tvudtt2fEzA1sXMxo
 8oI+bd1ZuOKJKPITegeAk+yUsZKmf+Hpx92yjWdYIJOCFQ1zfASY03eJow/2NhDU/ojLk1g5rVJ
 hkiFY4xfIYUxOmSFu79xt/OeSIKdrk15vaQTwqIg==
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id
 5b1f17b1804b1-4bdb28a92d4mr78256265e9.11.1797781951086; 
 Sun, 20 Dec 2026 07:52:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46c0163sm130382775e9.3.2026.12.20.07.52.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 07:52:30 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 15:52:28 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 39
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 769e6e95835a99d72ca5505a938a1c447f851488
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 15:52:28 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <53ee5a29f6f4e4d5a9b8de2ffa5614aa355b684f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfJDB-00000000829-3krc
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
Content-Type: multipart/mixed; boundary="===============3210556977100472543=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3210556977100472543==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zpfJUfcS4K0="; charset=UTF-8

--zpfJUfcS4K0=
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


Patch Set 39:

(14 co=
mments)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/c=
omment/f87705f4_81d6bf9e?usp=3Demail :
PS39, Line 17: once and its reply cr=
edited to each=2E
> Address _and port_, no?
Done


https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1747/comment/4671f607_5888836d?usp=3Demail :
PS39, Line =
25: now_secs=2E
> Do we need the now argument at all? Why not just use the =
global 'now'? You can test that way too rig [=E2=80=A6]
I moved probe_reply=
_from_packet() to ssl_pkt=2Ec instead, so probe=2Ec no longer needs now_sec=
s and its API stays as merged=2E Dropping the now argument would also chang=
e merged caller sand tests, so I'd rather leave it=2E


https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1747/comment/c90f1fd3_9bb2d06b?usp=3Demail :
PS39, =
Line 37: wave for remotes beyond the first=2E
> And continuing the handshak=
e from the CONTROL_V2 packets, without HARD_RESETs=2E
Done, added to the fo=
llow-ups=2E


File src/openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1747/comment/1b64781b_f7482339?usp=3Demail :
PS39, Line 4944: =
        options->server_probe =3D true;
> I think we should reject this on =
servers, right? Somewhere in the postprocess logic=2E
Done, rejected with -=
-tls-server in options_postprocess_verify_ce()=2E


File src/openvpn/probe=
=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/a9d95549_de1=
aba3d?usp=3Demail :
PS39, Line 160: probe_reply_from_packet(struct buffer *=
packet, struct probe_reply *reply)
> This looks like it belongs in ssl_pkt=
=2Ec, with all the packet framing=2E [=E2=80=A6]
Done, moved to ssl_pkt=2Ec=
, and its tests to test_pkt=2Ec=2E


File src/openvpn/probe_client=2Ec:

ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/faad2c24_6ddd2361?usp=
=3Demail :
PS39, Line 30: #include <mmsystem=2Eh> /* timeBeginPeriod() */
>=
 Consider using the more narrow timeapi=2Eh, which I think should be fine s=
ince Windows 10=2E
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/c=
omment/784d98ef_7a2750b3?usp=3Demail :
PS39, Line 60: #define PROBE_CUTOFF_=
MS 50
> The 50 ms only matters before any reply=2E [=E2=80=A6]
Done


https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/5afc5978_7d5c39c4?usp=3D=
email :
PS39, Line 180:      * actually protects the socket and may latch t=
he flag=2E */
> The next commit moves this block to probe_sockets_open agai=
n=2E [=E2=80=A6]
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/com=
ment/f73fb3c6_3968846e?usp=3Demail :
PS39, Line 200:         || sendto(sd, =
(const char *)BPTR(&probe), PROBE_PACKET_LEN, 0,
> This is quite a bit of o=
perations stuffed into a single if=2E [=E2=80=A6]
Done


https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1747/comment/7001e96d_f64b007e?usp=3Demail :
PS39,=
 Line 258:                    struct probe_result *results, int n)
> Can we=
 have some tests for the (security-relevant) checks this functions performs=
? Like the session- [=E2=80=A6]
Done


https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1747/comment/7dfda5bc_a3dbb66c?usp=3Demail :
PS39, Line 348:  * prob=
e sent or the first reply received, never past the window=2E */
> Could use=
 the remark that n is the length of the targets and results arrays=2E [=E2=
=80=A6]
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/045e=
d0ee_3c13a1a7?usp=3Demail :
PS39, Line 361:         /* An address several e=
ntries resolve to is probed once; the others
> Address _and port_=2E (Code =
already does addr_port_match(), which makes sense=2E [=E2=80=A6]
Done


htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/08901a2e_b97780ef?usp=
=3Demail :
PS39, Line 484:                                          ce->rem=
ote, ce->remote_port, 0, c->sig, ce->af, &ai);
> Nit: with --preresolve the=
 names are already in c->c1=2Edns_cache=2E [=E2=80=A6]
Done


https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/97aef130_d34b0df1?usp=3Demail :
=
PS39, Line 488:             continue;
> The other similar log lines are M_I=
NFO, why this one D_LOW?
Done



-- 
To view, visit https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1747?usp=3Demail
To unsubscribe, or for help writing ma=
il filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerr=
it-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number=
: 1747
Gerrit-PatchSet: 39
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Eco=
m>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Review=
er: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steff=
an@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention=
: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sun, 20 Dec 2026 15:52:28 +000=
0
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Lev St=
ipakov <lstipakov@gmail=2Ecom>
Comment-In-Reply-To: Steffan Karger <steffan=
@karger=2Eme>

--zpfJUfcS4K0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Ch=
ange</a></p><p>14 comments:</p><ul style=3D"list-style: none; padding: 0;">=
<li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"lis=
t-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><=
p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1747/comment/f87705f4_81d6bf9e?usp=3Demail">Patch Set #39, Line =
17:</a> <code style=3D"font-family:monospace,monospace">once and its reply =
credited to each=2E</code></p><p><blockquote style=3D"border-left: 1px soli=
d #aaa; margin: 10px 0; padding: 0 10px;">Address _and port_, no?</blockquo=
te></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1747/comment/4671f607_5888836d?usp=3Demail">Patch Set #39, Line 25:</a>=
 <code style=3D"font-family:monospace,monospace">now_secs=2E</code></p><p><=
blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0=
 10px;">Do we need the now argument at all? Why not just use the global &#3=
9;now&#39;? You can test that way too rig [=E2=80=A6]</blockquote></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I mo=
ved probe_reply_from_packet() to ssl_pkt=2Ec instead, so probe=2Ec no longe=
r needs now_secs and its API stays as merged=2E Dropping the now argument w=
ould also change merged caller sand tests, so I&#39;d rather leave it=2E</p=
></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/commen=
t/c90f1fd3_9bb2d06b?usp=3Demail">Patch Set #39, Line 37:</a> <code style=3D=
"font-family:monospace,monospace">wave for remotes beyond the first=2E</cod=
e></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; =
padding: 0 10px;">And continuing the handshake from the CONTROL_V2 packets,=
 without HARD_RESETs=2E</blockquote></p><p class=3D"blocks" style=3D"white-=
space: pre-wrap; word-wrap: break-word;">Done, added to the follow-ups=2E</=
p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/o=
ptions=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"mar=
gin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/1b64781b_f7482339?us=
p=3Demail">Patch Set #39, Line 4944:</a> <code style=3D"font-family:monospa=
ce,monospace">        options-&gt;server_probe =3D true;</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">I think we should reject this on servers, right? Somewhere in the postp=
rocess logic=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">Done, rejected with --tls-server in option=
s_postprocess_verify_ce()=2E</p></li></ul></li><li style=3D"margin: 0; padd=
ing: 0;"><p>File src/openvpn/probe=2Ec:</p><ul style=3D"list-style: none; p=
adding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/=
comment/a9d95549_de1aba3d?usp=3Demail">Patch Set #39, Line 160:</a> <code s=
tyle=3D"font-family:monospace,monospace">probe_reply_from_packet(struct buf=
fer *packet, struct probe_reply *reply)</code></p><p><blockquote style=3D"b=
order-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This looks li=
ke it belongs in ssl_pkt=2Ec, with all the packet framing=2E [=E2=80=A6]</b=
lockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap=
: break-word;">Done, moved to ssl_pkt=2Ec, and its tests to test_pkt=2Ec=2E=
</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn=
/probe_client=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/faad2c24_6ddd=
2361?usp=3Demail">Patch Set #39, Line 30:</a> <code style=3D"font-family:mo=
nospace,monospace">#include &lt;mmsystem=2Eh&gt; /* timeBeginPeriod() */</c=
ode></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0=
; padding: 0 10px;">Consider using the more narrow timeapi=2Eh, which I thi=
nk should be fine since Windows 10=2E</blockquote></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li sty=
le=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/784d98ef_7a=
2750b3?usp=3Demail">Patch Set #39, Line 60:</a> <code style=3D"font-family:=
monospace,monospace">#define PROBE_CUTOFF_MS 50</code></p><p><blockquote st=
yle=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">The 5=
0 ms only matters before any reply=2E [=E2=80=A6]</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p=
></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/commen=
t/5afc5978_7d5c39c4?usp=3Demail">Patch Set #39, Line 180:</a> <code style=
=3D"font-family:monospace,monospace">     * actually protects the socket an=
d may latch the flag=2E */</code></p><p><blockquote style=3D"border-left: 1=
px solid #aaa; margin: 10px 0; padding: 0 10px;">The next commit moves this=
 block to probe_sockets_open again=2E [=E2=80=A6]</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p=
></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/commen=
t/f73fb3c6_3968846e?usp=3Demail">Patch Set #39, Line 200:</a> <code style=
=3D"font-family:monospace,monospace">        || sendto(sd, (const char *)BP=
TR(&amp;probe), PROBE_PACKET_LEN, 0,</code></p><p><blockquote style=3D"bord=
er-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This is quite a =
bit of operations stuffed into a single if=2E [=E2=80=A6]</blockquote></p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
/comment/7001e96d_f64b007e?usp=3Demail">Patch Set #39, Line 258:</a> <code =
style=3D"font-family:monospace,monospace">                   struct probe_r=
esult *results, int n)</code></p><p><blockquote style=3D"border-left: 1px s=
olid #aaa; margin: 10px 0; padding: 0 10px;">Can we have some tests for the=
 (security-relevant) checks this functions performs? Like the session- [=E2=
=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Done</p></li><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1747/comment/7dfda5bc_a3dbb66c?usp=3Demail">Patch Set =
#39, Line 348:</a> <code style=3D"font-family:monospace,monospace"> * probe=
 sent or the first reply received, never past the window=2E */</code></p><p=
><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding:=
 0 10px;">Could use the remark that n is the length of the targets and resu=
lts arrays=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"whit=
e-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"margin=
: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/045ed0ee_3c13a1a7?usp=
=3Demail">Patch Set #39, Line 361:</a> <code style=3D"font-family:monospace=
,monospace">        /* An address several entries resolve to is probed once=
; the others</code></p><p><blockquote style=3D"border-left: 1px solid #aaa;=
 margin: 10px 0; padding: 0 10px;">Address _and port_=2E (Code already does=
 addr_port_match(), which makes sense=2E [=E2=80=A6]</blockquote></p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done<=
/p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comm=
ent/08901a2e_b97780ef?usp=3Demail">Patch Set #39, Line 484:</a> <code style=
=3D"font-family:monospace,monospace">                                      =
   ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;ai);</c=
ode></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0=
; padding: 0 10px;">Nit: with --preresolve the names are already in c-&gt;c=
1=2Edns_cache=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"mar=
gin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/97aef130_d34b0df1?us=
p=3Demail">Patch Set #39, Line 488:</a> <code style=3D"font-family:monospac=
e,monospace">            continue;</code></p><p><blockquote style=3D"border=
-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">The other similar =
log lines are M_INFO, why this one D_LOW?</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1747?usp=3Demail">change 1747</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c0=
6f2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1747 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 39 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf =
Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Li=
ci &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 20 Dec =
2026 15:52:28 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments:=
 Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div =
style=3D"display:none"> Comment-In-Reply-To: Lev Stipakov &lt;lstipakov@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: Steff=
an Karger &lt;steffan@karger=2Eme&gt; </div>

</body></html>
--zpfJUfcS4K0=--


--===============3210556977100472543==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3210556977100472543==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3210556977100472543==--

