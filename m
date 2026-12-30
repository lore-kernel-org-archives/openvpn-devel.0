Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDA0606A688
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UEx4Wk8T;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ll+TbVGM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HcNu7Vkp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fkZUJ95x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zm7jaqeulcQSOBfEn+B7Oo9nS8sZjL0OaWj4c/PEO+s=; b=UEx4Wk8T5CRnWl6kl6sbv0ACVi
	0vz2IE7/J4jEQncs2bU7+hbbj+bTANaU53iDgHBkFQLkarjE0ARH5An2v6GViNFxndVyyTqWxaq0r
	NMkC4yDx0VdHDmu5jAGBlJ315ERcpwGqNnGDhUbYA5Yah+vBQtCqrYbkPcK4ufiC4YGY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xivyO-000000004rm-0c1o;
	Wed, 30 Dec 2026 15:52:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xivyN-000000004rg-25zu
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:52:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WKSjTED6TtK4a2QCg20QegMC/F8CO55pTTa7CmKoP1k=; b=ll+TbVGM5isJJHhSW+WU63CnIY
 Ikj3cfJRshgZ9h4jzIzIvAx2tooGaZWeg13YSGg6uak8iCQ2by4rz83IyQ3EJ22E2cGlBG/KyuQZC
 Y7fNiDl/dgm94JFA97oRt4O8cxH5PUpXX+uJgUszQcV+d8JgUmX14c28lfwuH3/GfHR4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WKSjTED6TtK4a2QCg20QegMC/F8CO55pTTa7CmKoP1k=; b=HcNu7VkpN1uz9snkL366lNvNZX
 kS1vb6Hbhg5hA02W2UrcunorY97pOME81UfJz6Of75GlcOxKu9EJ7S0HqMFKleXpikQbyBJA34Ldp
 C96zndNfCxG9jCYf0TcTtawZVq+K86qAKRzDi0A2i5XabuJCzaLO8UZKqTloBOX43vZM=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xivyM-0000000068L-12lK for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:52:19 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso23073355e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 07:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798645932; x=1799250732; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WKSjTED6TtK4a2QCg20QegMC/F8CO55pTTa7CmKoP1k=;
 b=fkZUJ95xctQ5t/ZA6SQDdhKE31s5EDE9KaKz78NOJECZQh2TNTCjm620CWm85Rxpzo
 ksDXURQvoY0CSN6d9t5p7sNWWTGPMbLqFOsAJ5kW7JjXII1fcCRQs3FOz/wURJdD8adC
 O5DQadnHx4GiLG5dLgQGAzbYPiOqDHKYDQ3LDRb1og+vkwWY3SXuOss4m+SoEzlNh/fX
 kcARHWnneeJZpJgzW1cm69H1dlywyHaWmD4wBFREFYNKSadau5CrSHvs9rEtZGWEs9cW
 KSn63NG3dY3EN9XcFIfIFPotz7CMcQ/kgDelEN7+4Hm+TU/s/zS1JQOoGVazkUa8yxGB
 oRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798645932; x=1799250732;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WKSjTED6TtK4a2QCg20QegMC/F8CO55pTTa7CmKoP1k=;
 b=ghRf3iUQItnQjAg46eEJ3/TKWHyMBYS4Z/x7rPdPj/NllSlpYUGJVT34338JTSnK20
 IQhcd9uRuFvjUyBr8vZai3+ZPisWps8ac7Dmy+Y7vX32+caw5ySIqddwRxanyiuonI9E
 wklSx/ecayY4m8fP0SPt3PcvubF55Q+aY2I489pxyifTNdvY89P0XqGiCJmsYfFjf69Y
 60Tzt+0HYkg9lp+zUAHZyhOL7vdKY/852/g6V9LD7i5dzfO8V8MIxjJpDg72Pm46BJrp
 IgSoq38fLI9ucThq45n9WPhbr7HDSlefZoGEw0vf/0xeub7UB+4+0nm5MuThXLnSaw+w
 Ux/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHyTrB0jn62vMveHgR4/ZWcYBmLG3Xm+4gHmvG8wPJsscJpv0sg6fYDkaKhOUTgS30MfI+6MKC18j6K+3FL@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFqYG6fPV1VToSVZMh7G0MifP16ZxJ9zmbCjqk58MYWc81i4Oiv
 7sOcAVyXRk2B9KvK5qmROb3UlmIdrfKhHND7A5AYnwAvmY+uxb6li/2BQdQ83zXe54Na1d5Tmv9
 P/YWo0kUKfNcdi+9bii/hAmm6BmSuNKHVwMXVFPXec/xRfg79EWUfJx/vGRZoJ0RJuE3C
X-Gm-Gg: AZFdTZez6PtrUWjwr+qLZYEjjeWWVFk9sBNj1i4WtWQ+ceJM559kKwrHbiqEryzy1Ju
 Q7kP8Oe15gTAs3j/23QYfvVtIdbPXXIOLIaDf2eMpqaN6PrDqRuvBFI1FmqJ1m081L7VGNPAzkZ
 q4T6ha1/5uEk1o097i2tLVzfQOQusI7JkX6tDwbElPs6YeQbHcwC4V/eJEEJR10nh+A52HlKVh1
 XUXvp6vM2AI4zklNICz/+uOTaH0Ic86xuBGzaLuhqZ1FXw1htE0B1HybFgKqa7BDTfvG9vq7Xbh
 RdZG4MZogzsIHW0uo9lE35lbPawmdIecs8xpKClGoRET4y3kdT0gnjuqPM/A1vnKq08RNUs6Alr
 oZ7ak74P6fbVKAyI3YsRDD+M4J8XKM/Pnv0++L8zHcUbyy8HcIvLmRQL0CCFJxQ5JgXFzRN+3U1
 rQX5zc+o8CWxz0BrZWaDJseQ9YNhLlmqbxwXBhj03ghxBtdCfmTRmeCQZdH0OVadfUxRCJgWYBe
 SZ2fUQ8z5mFKa3SMyDS3p8H/Foz5aj23eQh7aWxfYjm2UYHYX0flCFfGT2509yr0wWx8PNC/TBX
 GgnfnSF0upSFw9DyG2Ba62bultAzCZ4dVqswzKFaic4lRENw1TUjkgp01gdfIE27wq4IANNZxJ/
 TQYs9ld31yH9wVdCysambyYr02wdDs2bh9YQp5zR0F/gH0PofalKC6BmvsfNtMhT/iUN/eoZxWM
 rK30vPeQiEAt07yFqm/oiOgCBnnhfUQrpTcezS0A==
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id
 5b1f17b1804b1-4bdcf8916bfmr420908895e9.5.1798645931432; 
 Wed, 30 Dec 2026 07:52:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm852374445e9.11.2026.12.30.07.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:52:11 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 15:52:09 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 35
X-Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
X-Gerrit-Change-Number: 1752
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1752?usp=email>
X-Gerrit-Commit: 7e8f0d75963e5a5c24cea7de070834d97094da16
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 15:52:09 +0000
In-Reply-To: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
References: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklkNzRjZmFlN2U5ZDY5MDI5ZDJkZGJmNjM1ZWU4NWEyYTZjZWRjM2Q4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c434388117ab315cbdcb3079a84eb74ee4bfe972-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xivyM-0000000068L-12lK
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Add
 --server-probe-reply and advertise a connect_lifetime
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3931886417768657263=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3931886417768657263==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JCOPrpGH8Xw="; charset=UTF-8

--JCOPrpGH8Xw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail )

Change subj=
ect: probe: Add --server-probe-reply and advertise a connect_lifetime
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 35: C=
ode-Review-1

(7 comments)

Commit Message:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1752/comment/65bce1ba_280640d7?usp=3Demail :
PS35, Line 13: se=
rver advertises=2E The defaults are 10 ms, weight 50 and priority 100=2E A
=
Why 100? The spec says implementations SHOULD use 0, and that only servers =
that should be deprioritised get a higher value=2E

Clients order by priori=
ty before they look at RTT, so with a default of 100 a server always loses =
to one that answers 0, no matter how far away that one is=2E That includes =
current master, which answers all zeroes, and any implementation that follo=
ws the spec=2E


File Changes=2Emd:

https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1752/comment/7af7beb6_6a3dc52b?usp=3Demail :
PS35, Line 7:   With `--s=
erver-probe`, a client probes all its UDP remotes before connecting
Not all=
: at most 32 are probed=2E Remove "all": "probes its UDP remotes" is enough=
=2E Please also mention that UDP servers now answer probes by default=2E


=
File doc/man-sections/server-options=2Erst:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1752/comment/2e0c6020_75aca319?usp=3Demail :
PS35, Line 673:  =
 Set what this server advertises to clients that probe it with
Please start=
 with "(UDP only)", like --connect-freq-initial=2E A TCP server accepts the=
 option without a warning, but never answers probes=2E


https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1752/comment/0a903327_0a543a6e?usp=3Demail :
PS35,=
 Line 679:      server-probe-reply max-latency-diff [weight] [priority]
Is =
this order deliberate? DNS SRV, the wire format and the client's log line a=
ll use priority, weight, max-latency-diff=2E Here, marking a server as a ba=
ckup means spelling out all three values, although priority has the stronge=
st effect=2E


File src/openvpn/probe=2Eh:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1752/comment/7b4ee717_2126178d?usp=3Demail :
PS35, Line 83:    =
  * 0 means it cannot, so it has to begin a fresh one=2E */
Not from this p=
atch, but related: "0 means it cannot, so it has to begin a fresh one" is o=
nly true if the client sent probe_only=3D1=2E If it sent probe_only=3D0, 0 =
means that the server refuses the connection, and the client should move on=
 to the next server or retry later=2E Maybe:

"0 means it cannot: after a p=
robe_only request it has to begin a fresh one, otherwise the server refuses=
 the connection=2E"


File src/openvpn/probe=2Ec:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1752/comment/06ea4c8b_49537bcb?usp=3Demail :
PS35, Line =
172:         return 0;
Why 0 for probe_only? We keep no state, so the cooki=
e in this reply is just as valid as for probe_only=3D0=2E As I read the spe=
c, the MUST is about servers that drop their state after replying=2E The ta=
ble in the probe reply section allows a client to continue with the third p=
acket after a probe_only=3D1 request, if connect_lifetime is at least 1=2E
=

With 0 here, a client that probes several servers and then connects to the=
 best one can't skip the round trip, unless it sends probe_only=3D0 to all =
of them=2E

Can we always return the lifetime? Then this function no longer=
 needs the request=2E The comment in probe_client=2Ec that says the server =
answers 0 to a probe_only request needs an update too=2E

@arne-openvpn@rfc=
2549=2Eorg: is that how you meant it in the spec?


File tests/unit_tests/o=
penvpn/test_probe=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752/com=
ment/748ad000_048597a3?usp=3Demail :
PS35, Line 527: test_probe_connect_lif=
etime(void **state)
This tests the helper, but not that the cookie really s=
tays valid that long=2E Could you add to test_pkt=2Ec, where now can be set=
:

- For --hand-window 1, 2, 59 and 60, and issue times across a time slot:=
 a session id from calculate_session_id_hmac() is still accepted by check_s=
ession_hmac_and_pkt_id() after probe_connect_lifetime() seconds=2E
- A P_CO=
NTROL_V1 with message id 1 that ACKs id 0 and carries the session id of a p=
robe reply is accepted=2E

For the clamp, please test 65535 and 65536 inste=
ad of 100000=2E In the comment, "capped at 65535" is clearer than "as far a=
s the field goes"=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1752?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
Gerrit-Change-Number: 1752
Ge=
rrit-PatchSet: 35
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf =
Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=
=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Sti=
pakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 30 Dec 2026 15:52:09 +0000
Gerrit-=
HasComments: Yes
Gerrit-Has-Labels: Yes

--JCOPrpGH8Xw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 35:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail">Vi=
ew Change</a></p><p>7 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D=
"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px=
;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1752/comment/65bce1ba_280640d7?usp=3Demail">Patch Set #35, L=
ine 13:</a> <code style=3D"font-family:monospace,monospace">server advertis=
es=2E The defaults are 10 ms, weight 50 and priority 100=2E A</code></p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Wh=
y 100? The spec says implementations SHOULD use 0, and that only servers th=
at should be deprioritised get a higher value=2E</p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Clients order by prior=
ity before they look at RTT, so with a default of 100 a server always loses=
 to one that answers 0, no matter how far away that one is=2E That includes=
 current master, which answers all zeroes, and any implementation that foll=
ows the spec=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>F=
ile Changes=2Emd:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752/comment/7af7beb6_6a3d=
c52b?usp=3Demail">Patch Set #35, Line 7:</a> <code style=3D"font-family:mon=
ospace,monospace">  With `--server-probe`, a client probes all its UDP remo=
tes before connecting</code></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">Not all: at most 32 are probed=2E Remove &=
quot;all&quot;: &quot;probes its UDP remotes&quot; is enough=2E Please also=
 mention that UDP servers now answer probes by default=2E</p></li></ul></li=
><li style=3D"margin: 0; padding: 0;"><p>File doc/man-sections/server-optio=
ns=2Erst:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752/comment/2e0c6020_75aca319?usp=
=3Demail">Patch Set #35, Line 673:</a> <code style=3D"font-family:monospace=
,monospace">  Set what this server advertises to clients that probe it with=
</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: b=
reak-word;">Please start with &quot;(UDP only)&quot;, like --connect-freq-i=
nitial=2E A TCP server accepts the option without a warning, but never answ=
ers probes=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p styl=
e=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1752/comment/0a903327_0a543a6e?usp=3Demail">Patch Set #35, Line 679:</=
a> <code style=3D"font-family:monospace,monospace">     server-probe-reply =
max-latency-diff [weight] [priority]</code></p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Is this order deliberate? D=
NS SRV, the wire format and the client&#39;s log line all use priority, wei=
ght, max-latency-diff=2E Here, marking a server as a backup means spelling =
out all three values, although priority has the strongest effect=2E</p></li=
></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=
=2Eh:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752/comment/7b4ee717_2126178d?usp=3Dem=
ail">Patch Set #35, Line 83:</a> <code style=3D"font-family:monospace,monos=
pace">     * 0 means it cannot, so it has to begin a fresh one=2E */</code>=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">Not from this patch, but related: &quot;0 means it cannot, so it has t=
o begin a fresh one&quot; is only true if the client sent probe_only=3D1=2E=
 If it sent probe_only=3D0, 0 means that the server refuses the connection,=
 and the client should move on to the next server or retry later=2E Maybe:<=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">&quot;0 means it cannot: after a probe_only request it has to begin a f=
resh one, otherwise the server refuses the connection=2E&quot;</p></li></ul=
></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Ec:</=
p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1752/comment/06ea4c8b_49537bcb?usp=3Demail">Pa=
tch Set #35, Line 172:</a> <code style=3D"font-family:monospace,monospace">=
        return 0;</code></p><p class=3D"blocks" style=3D"white-space: pre-w=
rap; word-wrap: break-word;">Why 0 for probe_only? We keep no state, so the=
 cookie in this reply is just as valid as for probe_only=3D0=2E As I read t=
he spec, the MUST is about servers that drop their state after replying=2E =
The table in the probe reply section allows a client to continue with the t=
hird packet after a probe_only=3D1 request, if connect_lifetime is at least=
 1=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: bre=
ak-word;">With 0 here, a client that probes several servers and then connec=
ts to the best one can&#39;t skip the round trip, unless it sends probe_onl=
y=3D0 to all of them=2E</p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Can we always return the lifetime? Then this fu=
nction no longer needs the request=2E The comment in probe_client=2Ec that =
says the server answers 0 to a probe_only request needs an update too=2E</p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">@arne-openvpn@rfc2549=2Eorg: is that how you meant it in the spec?</p></l=
i></ul></li><li style=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/o=
penvpn/test_probe=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752/comment/748ad000_=
048597a3?usp=3Demail">Patch Set #35, Line 527:</a> <code style=3D"font-fami=
ly:monospace,monospace">test_probe_connect_lifetime(void **state)</code></p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">This tests the helper, but not that the cookie really stays valid that lo=
ng=2E Could you add to test_pkt=2Ec, where now can be set:</p><ul class=3D"=
blocks"><li>For --hand-window 1, 2, 59 and 60, and issue times across a tim=
e slot: a session id from calculate_session_id_hmac() is still accepted by =
check_session_hmac_and_pkt_id() after probe_connect_lifetime() seconds=2E</=
li><li>A P_CONTROL_V1 with message id 1 that ACKs id 0 and carries the sess=
ion id of a probe reply is accepted=2E</li></ul><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">For the clamp, please te=
st 65535 and 65536 instead of 100000=2E In the comment, &quot;capped at 655=
35&quot; is clearer than &quot;as far as the field goes&quot;=2E</p></li></=
ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1752?usp=3Demail">change 1752</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1752?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc=
3d8 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1752 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 35 </div>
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
Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 30 Dec =
2026 15:52:09 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments:=
 Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</b=
ody></html>
--JCOPrpGH8Xw=--


--===============3931886417768657263==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3931886417768657263==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3931886417768657263==--

