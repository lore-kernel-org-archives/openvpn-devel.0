Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DB3606A31D
	for <openvpn-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GNDWJZcl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KYzM6alX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jbb8LvvZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ThcwJWrA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7M9irnpjwg3DINTwbrnBHKUIDS0e8pnqYjPGM8bxkF4=; b=GNDWJZcl2Ns+TbcuoH40rA0flP
	4PXnUd0npZXkkL0CK2/RwrFzm7gF7ylb+oOA+1iXsUxmarwb0YWQFhLCckvg9QPKx+ILLtCJuICQM
	8o/YvfS964nnB6Au1p5fccvQMAM+v+IqLM6VMCXYgRnZSE0aM2CXOnxe6jJoWVlzLMhc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xe9wK-000000003lU-3X00;
	Thu, 17 Dec 2026 11:46:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xe9wG-000000003lH-14Vi
 for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:46:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=P5nLW7/I7kpKg1E8G6a4kZfJh1Yo7ydHHbU/cxoKRgY=; b=KYzM6alXHlkQY4ghARNAoDgExy
 hZftfahQiqPK7jz/DG5slfx72cyKi+GsyR5VclQmoZVpVwfb9IcpP4T5kS8FJFtGnA7ZuhEgL0nEf
 9dDZ9wkoEaQ4n1gLKY+k3zrrYEsaUUxfDWULconkRawGwVXLJZihmGlLuBtvCWiUCsQs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=P5nLW7/I7kpKg1E8G6a4kZfJh1Yo7ydHHbU/cxoKRgY=; b=jbb8LvvZ/G8aBpy7Z/hhyn8wXr
 EIyyIqnfqf/zRhCW3cIPEIZ8QsFINal/OYCZdpGBNRQqSsVdYuAY4oRUDKHR0E5aCy4RZaTOXJtAh
 bZZRcNtKaPn+balNd2F9EHp8PPR4Tc7z1xt5u4CwlDZ/YBKAN3Qzw8XDfxHqQM/wiYgg=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xe9wD-000000006we-34fo for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 11:46:24 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ecbcb9b17fso85390f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 03:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797507975; x=1798112775; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=P5nLW7/I7kpKg1E8G6a4kZfJh1Yo7ydHHbU/cxoKRgY=;
 b=ThcwJWrAzTKSHJcKBtHRHXPD3R5Rzv0cIIwAkw4B9N8qhN6ocrN0Dpqncjlw5EewyA
 gLJemnm0YAr67O53S90e62t8sJTbh536TX3b+CRuyvv60aMT17YCN6viFQx70NlweyWd
 leHZvvy6gzmi7aeB9l6mWZCImyXbmXRKdrRhxXPT/a7w3N00d+jtH3b6++MiacbDsrTm
 Lm2l/RWRAmtfRphLr+1PZUE+EhRl9F4kS1ra45/Vmqi4uALjqplmekOIrx3k6VDnJt1i
 pc0SSSD8Gd07e5LeD7wgWiltoVI5r/v2dGQ4FcLVM05PdAOi97RzLz6HN45KzbB7AfKS
 xC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797507975; x=1798112775;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=P5nLW7/I7kpKg1E8G6a4kZfJh1Yo7ydHHbU/cxoKRgY=;
 b=MFEV1jVtOw6YCRGieKdP03vg76yp547JsVIrDUnPYwP4oc/rsmmBSGdmLyw/5BupHm
 ZU2bRL/k6kMBlWF9X/5u/rg7GYh70bYraIqMTmndxGph6nwecxDzeuttI0hrtpCnDvpd
 fdRoX/61g11FfG+fuOcnt01urboOvtBzep4MfoLs/Wo0WGqMuHxATmYiVlQ7+CSitEXa
 nRRE2rqxnigcRWMxUKr4KreR15Qwh6WdMQ3YswnW5Pw3ullzEvCUH8nZi6gGLCIp6xtp
 Q3aF5ELqRX9D1GXHwYIwDVp9raEBd6MbkDkCrVUUywxYEIoTU6U7tOdfN6VQq5gOePcL
 P2hA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6BmOXAnV/tXoDGorV+M+VsqUj2sPHkBPbvvFCGx11xk/fqbdhDddgnSHogqKsMAVcNnv3wUYW3jufmoVd@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF+S38bYDgngZ7okCYV0187F2kl7dLnfqtGE8rR0IRw3NdFPOQ8
 nmx6MIAtZSyjvpHIqcpdfrQ6k4ArM1rJ0xdHOtz4pCOjSYrYrVV6D6KfeBuIz3rDLuosvytfKqO
 jOP2iKi2Ibt5JICFm9FQF5mUPP1uwi1zZrPky9AkCUF2yAbN6LtR6g+Ii/zX1plZwhTmW
X-Gm-Gg: AZFdTZcn/Pq1yQzdbblczJgLWLPpsA3HEggO0gIh5M8jDcScuBP9Sox0d8cUmXdpmvG
 H5aa16y0bhZB6EqKqu6qr94nJ+iwhYmKV1axH+AKQf0SrAeIqlAJXVoCM1KeuypOWiqwOPks8rP
 wVkYsAnTOSdNnk6URSA/h8VvkwJX4ZG3l9bKzLctIMYotBoCI/hdllt+d894A4gwTgHU3aPsjqj
 KPxl9aTCdB2k+xc1gjVTDQPe4WNnqGz/zdSg0xGqB2UoEsoQyrd+65AlZaRn7MEec68jgVmGdcO
 X6wGcriiPWxnggE40mDD/2+MlDNs64nMTKJg3gUzPpwzA+KkpydwQ9LrWO4NZ9HGEkdZIaEL3v7
 dPnM4k3MqrvB5HKMvvJskS6LDPs6e5S9fLyDmmvYsdR0GyXYNuXgK23XKmanPz5MN9UJUgllZP/
 q0ETQQJUvamlTwgiTuSsT9CaVrota4+6uNIA3TMauW3VnMArvpyuys/smYjSWWUlBtiFBmEIsMv
 ulG0PJjeMYaukno1yHzN+56rRZs3kYYSdfgiDn9+3P9sqAV+nIhkb41yALe8bOCeYUcD7N7pHKk
 69SfpRHWycreZ9UEX0QzHqVwXJVJ5FZJE+PTS77IoV3f3t50EZR0MTx28FewLVTqrCFX37q4NjA
 rL/4tblsw5LnZMPyCtrIESoC93s0wxNaa33rgsQrx7VMoS13kIcOKgBVcvs19MjlT5s9ngRJAVG
 Ztj/0Inysnachb8Vm3A/3Qf46qr4IW7NlMvAMqpA==
X-Received: by 2002:a05:6000:2882:b0:4a5:ba8b:e00e with SMTP id
 ffacd0b85a97d-4ec1e800ee8mr2844946f8f.45.1797507974844; 
 Thu, 17 Dec 2026 03:46:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecc78fd833sm302594f8f.28.2026.12.17.03.46.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:46:14 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 17 Dec 2026 11:46:12 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 39
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 769e6e95835a99d72ca5505a938a1c447f851488
X-Gerrit-Comment-Date: Thu, 17 Dec 2026 11:46:12 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8b3ce40576e391f147228ec2f5af1142df177557-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xe9wD-000000006we-34fo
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
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8777242545733390410=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8777242545733390410==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="H0P1uNym40s="; charset=UTF-8

--H0P1uNym40s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 39: Code-Re=
view-1

(19 comments)

Patchset:

PS39: 
First round of review comments=2E =
It's quite a bit and quite complex code, so brain is toast now=2E Hopefully=
 enough to make a decent step towards completion=2E


Commit Message:

http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/2b10594e_aea84681?usp=
=3Demail :
PS39, Line 17: once and its reply credited to each=2E
Address _a=
nd port_, no?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/6a5=
3a1db_2b4af09c?usp=3Demail :
PS39, Line 25: now_secs=2E
Do we need the now =
argument at all? Why not just use the global 'now'? You can test that way t=
oo right, like already done in test_packet_id=2Ec?


https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1747/comment/e872f64e_c32c3321?usp=3Demail :
PS39, Lin=
e 37: wave for remotes beyond the first=2E
And continuing the handshake fro=
m the CONTROL_V2 packets, without HARD_RESETs=2E


File doc/man-sections/cl=
ient-options=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/commen=
t/03ad8c4c_23f374c5?usp=3Demail :
PS39, Line 614:   their configured order=
=2E
Does this change with future patch sets? The RFC text doesn't say how t=
o handle this case=2E It seems reasonable, at least for now, but I think we=
 should check with the networking gurus=2E @arne-openvpn@rfc2549=2Eorg, @ge=
rt@greenie=2Emuc=2Ede, any opinions on this approach?


File src/openvpn/op=
tions=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/d113e9f=
5_564fbd2a?usp=3Demail :
PS39, Line 4944:         options->server_probe =3D=
 true;
I think we should reject this on servers, right? Somewhere in the po=
stprocess logic=2E


File src/openvpn/probe=2Ec:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1747/comment/9cdb403c_b0bd558e?usp=3Demail :
PS39, Line =
160: probe_reply_from_packet(struct buffer *packet, struct probe_reply *rep=
ly)
This looks like it belongs in ssl_pkt=2Ec, with all the packet framing=
=2E (It would allow change now_secs back to now, but I think it's better to=
 not use `now` for local variables=2E It is mostly just confusing=2E)


Fil=
e src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1747/comment/4962cd08_e4abbd19?usp=3Demail :
PS39, Line 30: #include <mmsy=
stem=2Eh> /* timeBeginPeriod() */
Consider using the more narrow timeapi=2E=
h, which I think should be fine since Windows 10=2E


https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/1747/comment/5c795e4a_4bf207f7?usp=3Demail :
PS39, Li=
ne 60: #define PROBE_CUTOFF_MS 50
Isn't this very short? It might be enough=
 for scenario's where at least one of the servers is nearby, but if a clien=
t is on mobile, sattelite, other high-latency link, the probing would proba=
bly just not work=2E The RFC gives 200 ms as an example to wait for a probe=
 reply when connecting=2E

This might also be a corner case where the RFC n=
eeds to be updated? I guess we can't wait forever for the last reply, so we=
 need some cutoff=2E But what would be a reasonable value? @arne-openvpn@rf=
c2549=2Eorg, @gert@greenie=2Emuc=2Ede, opinions?

Edit: discussion with @ar=
ne-openvpn@rfc2549=2Eorg on #openvpn-devel suggests: set to 500 for now, ba=
sed on cross-ocean RTT being already around 200 ms=2E In parallel, think so=
me more and update the RFC=2E If the implementation needs further changes, =
can happen in a follow-up patch=2E

Edit2: now I'm wondering if we need thi=
s cutoff at all, we already have the probe window (1s)=2E Should we not jus=
t wait until the probe windows ends?


https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1747/comment/d3f1bb79_d8eac155?usp=3Demail :
PS39, Line 160:        =
    && !(ce->flags & CE_DISABLED);
We we check for tls-auth/tls-crypt here =
too? Because currently we would send out unwrapped probes to those servers=
=2E I know this will be fixed later, but people are actually running the co=
de from master, so let's not degrade their security until we also include t=
he tls-wrap support=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/co=
mment/042b1773_1b815314?usp=3Demail :
PS39, Line 180:      * actually prote=
cts the socket and may latch the flag=2E */
The next commit moves this bloc=
k to probe_sockets_open again=2E Can we maybe place it there directly?


ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/57482bea_cc7471a4?usp=
=3Demail :
PS39, Line 200:         || sendto(sd, (const char *)BPTR(&probe)=
, PROBE_PACKET_LEN, 0,
This is quite a bit of operations stuffed into a sin=
gle if=2E Can we at least split out the buffer writing and sending, with se=
parate error messages?

That might also make the code obvious enough to no =
longer need the comment=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
7/comment/149bcfe5_cadce5a0?usp=3Demail :
PS39, Line 258:                  =
  struct probe_result *results, int n)
Can we have some tests for the (secu=
rity-relevant) checks this functions performs? Like the session-id matching=
 and (if it stays) source-address check?


https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1747/comment/fc603de3_f82abcfe?usp=3Demail :
PS39, Line 273:    =
         && addr_port_match(from, &targets[j]=2Edest))
Should we match on t=
he source address here? The RFC doesn't say so=2E And I'm not sure if it br=
eaks some setups=2E @arne-openvpn@rfc2549=2Eorg?


https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1747/comment/9584211e_02c27bdf?usp=3Demail :
PS39, Line =
348:  * probe sent or the first reply received, never past the window=2E */=

Could use the remark that n is the length of the targets and results array=
s=2E Or name it len?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comm=
ent/2084c33f_115f186b?usp=3Demail :
PS39, Line 361:         /* An address s=
everal entries resolve to is probed once; the others
Address _and port_=2E =
(Code already does addr_port_match(), which makes sense=2E Just address cou=
ld result in many different actual servers due to NAT and whatnot=2E)

Also=
 in line 252=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/a=
e511ef0_491ef482?usp=3Demail :
PS39, Line 440:     if (!c->options=2Eserver=
_probe || !c->first_time)
first_time stays false after a SIGHUP, but we rel=
oad the config and conenction list=2E After a reload, --server-probe silent=
ly does nothing, which is surprising behaviour=2E Can we probe once per lis=
t build instead?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/=
c0506aa3_5bbede2c?usp=3Demail :
PS39, Line 484:                            =
              ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai);
Nit: wi=
th --preresolve the names are already in c->c1=2Edns_cache=2E Can't you use=
 get_cached_dns_entry()?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/=
comment/8e759956_8b55deaa?usp=3Demail :
PS39, Line 488:             continu=
e;
The other similar log lines are M_INFO, why this one D_LOW?



-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b=
4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: 39
Gerrit-Owner: L=
ev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerri=
t-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@=
mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Ger=
rit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Dat=
e: Thu, 17 Dec 2026 11:46:12 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Label=
s: Yes

--H0P1uNym40s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 39:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vi=
ew Change</a></p><p>19 comments:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1747?tab=3Dcomments&amp;usp=3Demail">Patch Set #39:</a> </p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Firs=
t round of review comments=2E It&#39;s quite a bit and quite complex code, =
so brain is toast now=2E Hopefully enough to make a decent step towards com=
pletion=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>Commit=
 Message:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/2b10594e_aea84681?usp=
=3Demail">Patch Set #39, Line 17:</a> <code style=3D"font-family:monospace,=
monospace">once and its reply credited to each=2E</code></p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Address _and p=
ort_, no?</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1747/comment/6a53a1db_2b4af09c?usp=3Demail">Patch Set #39, Line 25:</a> <c=
ode style=3D"font-family:monospace,monospace">now_secs=2E</code></p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Do we =
need the now argument at all? Why not just use the global &#39;now&#39;? Yo=
u can test that way too right, like already done in test_packet_id=2Ec?</p>=
</li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment=
/e872f64e_c32c3321?usp=3Demail">Patch Set #39, Line 37:</a> <code style=3D"=
font-family:monospace,monospace">wave for remotes beyond the first=2E</code=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">And continuing the handshake from the CONTROL_V2 packets, without HAR=
D_RESETs=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File =
doc/man-sections/client-options=2Erst:</p><ul style=3D"list-style: none; pa=
dding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin=
-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/c=
omment/03ad8c4c_23f374c5?usp=3Demail">Patch Set #39, Line 614:</a> <code st=
yle=3D"font-family:monospace,monospace">  their configured order=2E</code><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Does this change with future patch sets? The RFC text doesn&#39;t say h=
ow to handle this case=2E It seems reasonable, at least for now, but I thin=
k we should check with the networking gurus=2E @arne-openvpn@rfc2549=2Eorg,=
 @gert@greenie=2Emuc=2Ede, any opinions on this approach?</p></li></ul></li=
><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><=
ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding:=
 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/1747/comment/d113e9f5_564fbd2a?usp=3Demail">Patch=
 Set #39, Line 4944:</a> <code style=3D"font-family:monospace,monospace">  =
      options-&gt;server_probe =3D true;</code></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">I think we should rejec=
t this on servers, right? Somewhere in the postprocess logic=2E</p></li></u=
l></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Ec:<=
/p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/9cdb403c_b0bd558e?usp=3Demail">P=
atch Set #39, Line 160:</a> <code style=3D"font-family:monospace,monospace"=
>probe_reply_from_packet(struct buffer *packet, struct probe_reply *reply)<=
/code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">This looks like it belongs in ssl_pkt=2Ec, with all the packet f=
raming=2E (It would allow change now_secs back to now, but I think it&#39;s=
 better to not use `now` for local variables=2E It is mostly just confusing=
=2E)</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/ope=
nvpn/probe_client=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/4962cd08_=
e4abbd19?usp=3Demail">Patch Set #39, Line 30:</a> <code style=3D"font-famil=
y:monospace,monospace">#include &lt;mmsystem=2Eh&gt; /* timeBeginPeriod() *=
/</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">Consider using the more narrow timeapi=2Eh, which I think shou=
ld be fine since Windows 10=2E</p></li><li style=3D"margin: 0; padding: 0 0=
 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/1747/comment/5c795e4a_4bf207f7?usp=3Demail">Patch Set=
 #39, Line 60:</a> <code style=3D"font-family:monospace,monospace">#define =
PROBE_CUTOFF_MS 50</code></p><p class=3D"blocks" style=3D"white-space: pre-=
wrap; word-wrap: break-word;">Isn&#39;t this very short? It might be enough=
 for scenario&#39;s where at least one of the servers is nearby, but if a c=
lient is on mobile, sattelite, other high-latency link, the probing would p=
robably just not work=2E The RFC gives 200 ms as an example to wait for a p=
robe reply when connecting=2E</p><p class=3D"blocks" style=3D"white-space: =
pre-wrap; word-wrap: break-word;">This might also be a corner case where th=
e RFC needs to be updated? I guess we can&#39;t wait forever for the last r=
eply, so we need some cutoff=2E But what would be a reasonable value? @arne=
-openvpn@rfc2549=2Eorg, @gert@greenie=2Emuc=2Ede, opinions?</p><p class=3D"=
blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Edit: discu=
ssion with @arne-openvpn@rfc2549=2Eorg on #openvpn-devel suggests: set to 5=
00 for now, based on cross-ocean RTT being already around 200 ms=2E In para=
llel, think some more and update the RFC=2E If the implementation needs fur=
ther changes, can happen in a follow-up patch=2E</p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Edit2: now I&#39;m won=
dering if we need this cutoff at all, we already have the probe window (1s)=
=2E Should we not just wait until the probe windows ends?</p></li><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/d3f1bb79_d8ea=
c155?usp=3Demail">Patch Set #39, Line 160:</a> <code style=3D"font-family:m=
onospace,monospace">           &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED)=
;</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">We we check for tls-auth/tls-crypt here too? Because currently=
 we would send out unwrapped probes to those servers=2E I know this will be=
 fixed later, but people are actually running the code from master, so let&=
#39;s not degrade their security until we also include the tls-wrap support=
=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/=
comment/042b1773_1b815314?usp=3Demail">Patch Set #39, Line 180:</a> <code s=
tyle=3D"font-family:monospace,monospace">     * actually protects the socke=
t and may latch the flag=2E */</code></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">The next commit moves this block =
to probe_sockets_open again=2E Can we maybe place it there directly?</p></l=
i><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: =
4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/57=
482bea_cc7471a4?usp=3Demail">Patch Set #39, Line 200:</a> <code style=3D"fo=
nt-family:monospace,monospace">        || sendto(sd, (const char *)BPTR(&am=
p;probe), PROBE_PACKET_LEN, 0,</code></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">This is quite a bit of operations=
 stuffed into a single if=2E Can we at least split out the buffer writing a=
nd sending, with separate error messages?</p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">That might also make the code=
 obvious enough to no longer need the comment=2E</p></li><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/149bcfe5_cadce5a0?usp=
=3Demail">Patch Set #39, Line 258:</a> <code style=3D"font-family:monospace=
,monospace">                   struct probe_result *results, int n)</code><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Can we have some tests for the (security-relevant) checks this function=
s performs? Like the session-id matching and (if it stays) source-address c=
heck?</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"mar=
gin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
7/comment/fc603de3_f82abcfe?usp=3Demail">Patch Set #39, Line 273:</a> <code=
 style=3D"font-family:monospace,monospace">            &amp;&amp; addr_port=
_match(from, &amp;targets[j]=2Edest))</code></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Should we match on the s=
ource address here? The RFC doesn&#39;t say so=2E And I&#39;m not sure if i=
t breaks some setups=2E @arne-openvpn@rfc2549=2Eorg?</p></li><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/9584211e_02c27bdf?=
usp=3Demail">Patch Set #39, Line 348:</a> <code style=3D"font-family:monosp=
ace,monospace"> * probe sent or the first reply received, never past the wi=
ndow=2E */</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">Could use the remark that n is the length of the targ=
ets and results arrays=2E Or name it len?</p></li><li style=3D"margin: 0; p=
adding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/2084c33f_115f186b?usp=3Demail=
">Patch Set #39, Line 361:</a> <code style=3D"font-family:monospace,monospa=
ce">        /* An address several entries resolve to is probed once; the ot=
hers</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">Address _and port_=2E (Code already does addr_port_match(),=
 which makes sense=2E Just address could result in many different actual se=
rvers due to NAT and whatnot=2E)</p><p class=3D"blocks" style=3D"white-spac=
e: pre-wrap; word-wrap: break-word;">Also in line 252=2E</p></li><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/ae511ef0_491e=
f482?usp=3Demail">Patch Set #39, Line 440:</a> <code style=3D"font-family:m=
onospace,monospace">    if (!c-&gt;options=2Eserver_probe || !c-&gt;first_t=
ime)</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">first_time stays false after a SIGHUP, but we reload the co=
nfig and conenction list=2E After a reload, --server-probe silently does no=
thing, which is surprising behaviour=2E Can we probe once per list build in=
stead?</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"ma=
rgin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
47/comment/c0506aa3_5bbede2c?usp=3Demail">Patch Set #39, Line 484:</a> <cod=
e style=3D"font-family:monospace,monospace">                               =
          ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;=
ai);</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">Nit: with --preresolve the names are already in c-&gt;c1=2E=
dns_cache=2E Can&#39;t you use get_cached_dns_entry()?</p></li><li style=3D=
"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/8e759956_8b55de=
aa?usp=3Demail">Patch Set #39, Line 488:</a> <code style=3D"font-family:mon=
ospace,monospace">            continue;</code></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">The other similar log li=
nes are M_INFO, why this one D_LOW?</p></li></ul></li></ul><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">c=
hange 1747</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1747 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 39 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt=
;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;ls=
tipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Comment-Date: Thu, 17 Dec 2026 11:46:12 +0000 </div>
<di=
v style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"disp=
lay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--H0P1uNym40s=--


--===============8777242545733390410==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8777242545733390410==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8777242545733390410==--

